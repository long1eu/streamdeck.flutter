part of '../streamdeck_flutter.dart';

final _logPlugin = Logger('StreamDeckPlugin');

typedef ActionWidgetBuilder = Widget Function(BuildContext context);

/// Default values from the SD plugin schema that are omitted
/// from the manifest output to keep it clean.
const _manifestDefaults = <String, dynamic>{
  'SupportedInMultiActions': true,
  'DisableCaching': false,
  'DisableAutomaticStates': false,
  'VisibleInActionsList': true,
  'UserTitleEnabled': true,
  'FontUnderline': false,
  'Readonly': false,
  'DontAutoSwitchWhenInstalled': false,
};

dynamic _cleanManifest(dynamic value) {
  if (value is Map<String, dynamic>) {
    final cleaned = <String, dynamic>{};
    for (final entry in value.entries) {
      final v = _cleanManifest(entry.value);
      if (v == null) continue;
      if (_manifestDefaults.containsKey(entry.key) && _manifestDefaults[entry.key] == v) {
        continue;
      }
      cleaned[entry.key] = v;
    }
    return cleaned;
  }
  if (value is List) {
    return value.map(_cleanManifest).toList();
  }
  return value;
}

class StreamDeckPlugin extends StatefulWidget {
  StreamDeckPlugin({
    super.key,
    required this.setup,
    required this.manifest,
    this.layout = const StreamDeckLayout.sdPlus(),
    this.maxReconnectAttempts = 5,
    this.maxFps = 10,
    this.deviceId,
  }) : assert(() {
         // Validate unique action IDs.
         final ids = manifest.actions.map((a) => a.id).toList();
         final dupes = ids.where((id) => ids.indexOf(id) != ids.lastIndexOf(id)).toSet();
         if (dupes.isNotEmpty) {
           throw FlutterError('Duplicate action IDs: ${dupes.join(', ')}');
         }
         // Validate every action has a builder.
         for (final action in manifest.actions) {
           if (action.builder == null) {
             throw FlutterError('Action "${action.id}" is missing a builder.');
           }
         }
         // Validate HeadlessFlutterBinding is initialized.
         if (WidgetsBinding.instance is! HeadlessFlutterBinding) {
           throw FlutterError(
             'Call HeadlessFlutterBinding.ensureInitialized() '
             'before runApp().',
           );
         }
         return true;
       }());

  final PluginSetup setup;
  final PluginManifest manifest;
  final StreamDeckLayout layout;
  final int maxReconnectAttempts;
  final int maxFps;
  final String? deviceId;

  @override
  State<StreamDeckPlugin> createState() => _StreamDeckPluginState();
}

class _StreamDeckPluginState extends State<StreamDeckPlugin> {
  late final _raster = RasterService(maxFps: widget.maxFps);

  late final _client = StreamDeckClient(
    widget.setup,
    maxReconnectAttempts: widget.maxReconnectAttempts,
    onDisconnect: _handleDisconnect,
    onReconnect: _handleReconnect,
  );
  StreamSubscription<ActionFrame>? _frames;

  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _writeManifest();
    _logVmServiceUrl();
    _setup();
  }

  void _logVmServiceUrl() {
    final info = developer.Service.getInfo();
    info.then((serviceInfo) {
      final uri = serviceInfo.serverUri;
      if (uri != null) {
        _logPlugin.info('VM Service: $uri');
        _logPlugin.info(
          'DevTools: $uri'
          'devtools/?uri=ws://${uri.host}:${uri.port}'
          '${uri.path}ws',
        );
      }
    });
  }

  /// Writes manifest.json next to the running binary so the
  /// SD plugin bundle always has an up-to-date manifest.
  void _writeManifest() {
    try {
      final binary = File(Platform.resolvedExecutable);
      // Binary is at .sdPlugin/<app>.app/Contents/MacOS/<binary>
      // Manifest goes at .sdPlugin/manifest.json
      final pluginDir = binary.parent.parent.parent.parent;
      final manifestFile = File('${pluginDir.path}/manifest.json');

      final json = jsonDecode(jsonEncode(widget.manifest.toJson())) as Map<String, dynamic>;

      final actions = json['Actions'] as List<dynamic>;
      for (final action in actions.cast<Map<String, dynamic>>()) {
        // Prefix action IDs with the plugin UUID.
        final id = action['UUID'] as String;
        if (!id.contains('.')) {
          action['UUID'] = '${widget.manifest.uuid}.$id';
        }
        // Auto-add default Encoder block if controllers include
        // Encoder but no Encoder config was specified.
        final controllers = action['Controllers'] as List<dynamic>?;
        if (controllers != null && controllers.contains('Encoder') && !action.containsKey('Encoder')) {
          action['Encoder'] = {'layout': 'assets/layouts/canvas.json'};
        }
      }

      final cleaned = _cleanManifest(json);
      final output = const JsonEncoder.withIndent('  ').convert(cleaned);
      manifestFile.writeAsStringSync('$output\n');
      _logPlugin.info('Wrote ${manifestFile.path}');
    } on Exception catch (e) {
      _logPlugin.warning('Could not write manifest.json: $e');
    }
  }

  Future<void> _setup() async {
    _logPlugin.info('Setting up StreamDeckPlugin...');

    try {
      await _client.connect();
    } on Exception catch (error, stackTrace) {
      _logPlugin.severe('Connection failed: ', error, stackTrace);
      return;
    }
    _logPlugin.info('Connected');
    _frames = _raster.frames.listen(_onFrame);

    _logPlugin.info('Starting frame capture');
    _raster.start();
  }

  void _onFrame(ActionFrame event) {
    // _logPlugin.fine('Sending [${event.context.type.name}] for context ${event.context.context}');
    if (event.context.type == .keypad) {
      _client.setImage(context: event.context.context, data: Uint8List.fromList(event.bytes));
    } else {
      _client.setFeedback(context: event.context.context, data: Uint8List.fromList(event.bytes));
    }
  }

  void _handleDisconnect() {
    _logPlugin.warning('Stream Deck disconnected, stopping capture');
    _raster.stop();
  }

  void _handleReconnect() {
    _logPlugin.info('Stream Deck reconnected, restarting capture');
    _raster.start();
  }

  ActionWidgetBuilder? _builderFor(ActionInfo info) {
    for (final action in widget.manifest.actions) {
      if ('${widget.manifest.uuid}.${action.id}' == info.action) {
        // Check for a state-specific builder first.
        if (info.state < action.states.length) {
          final stateBuilder = action.states[info.state].builder;
          if (stateBuilder != null) return stateBuilder;
        }
        return action.builder;
      }
    }
    return null;
  }

  @override
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _frames?.cancel();
    _raster.dispose();
    _client.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final layout = widget.layout;
    return StreamDeck(
      client: _client,
      raster: _raster,
      layout: layout,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: DefaultTextStyle(
          style: const TextStyle(color: Colors.white, fontSize: 14, decoration: TextDecoration.none),
          child: SizedBox(
            width: layout.canvasWidth,
            height: layout.canvasHeight,
            child: ColoredBox(
              color: Colors.black,
              child: StreamBuilder(
                stream: _client.actions,
                initialData: const <String, ActionInfo>{},
                builder: (context, snapshot) {
                  var actions = snapshot.data!;

                  if (widget.deviceId != null) {
                    actions = Map.fromEntries(actions.entries.where((value) => value.value.device == widget.deviceId));
                  }

                  return Stack(
                    children: [
                      for (final action in actions.values)
                        StreamDeck(
                          info: action,
                          raster: _raster,
                          layout: layout,
                          client: _client,
                          child: Builder(
                            builder: (context) {
                              return _builderFor(action)?.call(context) ??
                                  SizedBox(child: Text('No builder for: ${action.action}'));
                            },
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
