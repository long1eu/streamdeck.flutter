import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' hide KeyDownEvent, KeyUpEvent;
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/binding.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/dial.dart';
import 'package:streamdeck_flutter/src/keypad.dart';
import 'package:streamdeck_flutter/src/raster.dart';

import 'frame.dart';

final _logPlugin = Logger('StreamDeckPlugin');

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
    required this.connection,
    required this.manifest,
    this.layouts,
    this.maxReconnectAttempts = 5,
    this.maxFps = 10,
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
         // Validate HeadlessBinding is initialized.
         if (WidgetsBinding.instance is! HeadlessBinding) {
           throw FlutterError(
             'Call HeadlessBinding.ensureInitialized() '
             'before runApp().',
           );
         }
         return true;
       }());

  final ConnectionInfo connection;
  final Manifest manifest;
  final Map<DeviceType, Layout>? layouts;
  final int maxReconnectAttempts;
  final int maxFps;

  @override
  State<StreamDeckPlugin> createState() => _StreamDeckPluginState();
}

class _StreamDeckPluginState extends State<StreamDeckPlugin> {
  static const _sizeChannel = MethodChannel('com.example.flutter/size');
  late final _raster = Raster();

  Layout? _layoutFor(DeviceData device) {
    return widget.layouts?[device.type] ?? Layout.fromDevice(device);
  }

  late final _client = Client(widget.connection, maxReconnectAttempts: widget.maxReconnectAttempts);
  StreamSubscription<ActionFrame>? _frames;
  StreamSubscription<Connection>? _connectionSub;

  bool _disposed = false;
  int _lastWidth = 0;
  int _lastHeight = 0;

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
        // Write VM URL to a file so the CLI run command can attach.
        try {
          final binary = File(Platform.resolvedExecutable);
          final pluginDir = binary.parent.parent.parent.parent;
          File('${pluginDir.path}/.vm_service').writeAsStringSync('$uri');
        } on Exception catch (_) {}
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
        // Ensure all encoder actions have the correct layout path
        // based on the plugin's assets directory.
        final controllers = action['Controllers'] as List<dynamic>?;
        if (controllers != null && controllers.contains('Encoder')) {
          final assetsDir = widget.manifest.icon.split('/').first;
          final encoder = (action['Encoder'] as Map<String, dynamic>?) ?? {};
          encoder['layout'] = '$assetsDir/layouts/canvas.json';
          action['Encoder'] = encoder;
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
    _logPlugin.info('Listen for Stream Deck connection changes');
    _connectionSub = _client.connection.listen(_onConnectionChanged);

    _logPlugin.info('Setting up StreamDeckPlugin...');

    try {
      await _client.connect();
    } on Exception catch (error, stackTrace) {
      _logPlugin.severe('Connection failed: ', error, stackTrace);
      return;
    }
    _logPlugin.info('Connected: ${_client.info.info}');
    _frames = _raster.frames.listen(_onFrame);
    _logPlugin.info('Starting frame capture');

    _raster.start();
  }

  void _onFrame(ActionFrame frame) {
    _logPlugin.fine('Sending [${frame.action.payload.controller?.name}] for context ${frame.action.context}');
    if (frame.action.payload.controller == .keypad) {
      _client.setImage(context: frame.action.context, data: Uint8List.fromList(frame.bytes));
    } else {
      _client.setFeedback(context: frame.action.context, data: Uint8List.fromList(frame.bytes));
    }
  }

  void _onConnectionChanged(Connection state) {
    switch (state) {
      case Connection.disconnected:
      case Connection.reconnecting:
      case Connection.failed:
        _logPlugin.warning('Stream Deck $state, stopping capture');
        _raster.stop();
      case Connection.connected:
        _logPlugin.info('Stream Deck connected, starting capture');
        _raster.start();
      case Connection.connecting:
        break;
    }
  }

  WidgetBuilder? _builderFor(ActionInfo info) {
    for (final action in widget.manifest.actions) {
      if ('${widget.manifest.uuid}.${action.id}' == info.action) {
        if (info.payload.state < action.states.length) {
          final stateBuilder = action.states[info.payload.state].builder;
          if (stateBuilder != null) return stateBuilder as WidgetBuilder;
        }
        return action.builder as WidgetBuilder?;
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
    _connectionSub?.cancel();
    _frames?.cancel();
    _raster.dispose();
    _client.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: DefaultTextStyle(
        style: const TextStyle(color: Colors.white, fontSize: 14, decoration: TextDecoration.none),
        child: StreamBuilder(
          stream: Rx.combineLatest2(
            _client.devices,
            _client.grid,
            (Map<String, DeviceData> d, Map<String, List<ActionInfo>> g) => (d, g),
          ),
          initialData: (const <String, DeviceData>{}, const <String, List<ActionInfo>>{}),
          builder: (context, snapshot) {
            final (devices, grid) = snapshot.data!;

            final sections = <Widget>[];
            double maxWidth = 0;
            double totalHeight = 0;

            for (final entry in grid.entries) {
              final actions = entry.value;
              final device = devices[entry.key]!;
              final layout = _layoutFor(device);
              if (layout == null) continue;

              if (layout.packedWidth > maxWidth) {
                maxWidth = layout.packedWidth;
              }
              const titleHeight = 27.0;
              const sectionPadding = 12.0;
              totalHeight += layout.packedHeight + titleHeight + sectionPadding * 2;

              sections.add(
                Container(
                  margin: const EdgeInsets.all(sectionPadding),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          '${device.name} (${device.type.label})',
                          style: const TextStyle(color: Colors.white54, fontSize: 11),
                        ),
                      ),
                      const Divider(color: Colors.white54),
                      SizedBox(
                        width: layout.packedWidth,
                        height: layout.packedHeight,
                        child: ColoredBox(
                          color: Colors.black,
                          child: CustomMultiChildLayout(
                            delegate: _DeviceGridDelegate(layout, actions),
                            children: [
                              for (final action in actions)
                                LayoutId(
                                  id: action.context,
                                  child: _DeviceSlot(
                                    action: action,
                                    raster: _raster,
                                    layout: layout,
                                    client: _client,
                                    builder: _builderFor(action),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (maxWidth > 0 && totalHeight > 0) {
              final w = maxWidth.toInt();
              final h = totalHeight.toInt();
              if (w != _lastWidth || h != _lastHeight) {
                _lastWidth = w;
                _lastHeight = h;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _logPlugin.info('Requesting window resize: ${w}x$h');
                  _sizeChannel.invokeMethod<void>('resize', {'width': w, 'height': h});
                });
              }
            }

            return Wrap(children: sections);
          },
        ),
      ),
    );
  }
}

class _DeviceGridDelegate extends MultiChildLayoutDelegate {
  _DeviceGridDelegate(this.layout, this.actions);

  final Layout layout;
  final List<ActionInfo> actions;

  @override
  void performLayout(Size size) {
    for (final action in actions) {
      final id = action.context;
      if (!hasChild(id)) continue;

      final col = action.payload.coordinates.column;
      final row = action.payload.coordinates.row;

      if (action.payload.controller == ActionType.encoder) {
        final w = layout.touchSlotWidth;
        final h = layout.touchHeight;
        layoutChild(id, BoxConstraints.tight(Size(w, h)));
        final keysH =
            layout.keyMarginTop +
            layout.keyRows * layout.keySize +
            (layout.keyRows - 1) * layout.keyGap +
            layout.keyGap;
        positionChild(id, Offset(layout.keyMarginLeft + col * w, keysH));
      } else {
        final s = layout.keySize;
        layoutChild(id, BoxConstraints.tight(Size(s, s)));
        positionChild(
          id,
          Offset(layout.keyMarginLeft + col * (s + layout.keyGap), layout.keyMarginTop + row * (s + layout.keyGap)),
        );
      }
    }
  }

  @override
  bool shouldRelayout(_DeviceGridDelegate oldDelegate) {
    return layout != oldDelegate.layout || actions != oldDelegate.actions;
  }
}

class _DeviceSlot extends StatelessWidget {
  const _DeviceSlot({
    required this.action,
    required this.raster,
    required this.layout,
    required this.client,
    this.builder,
  });

  final ActionInfo action;
  final Raster raster;
  final Layout layout;
  final Client client;
  final WidgetBuilder? builder;

  Widget _placeholder({required WidgetBuilder builder}) {
    if (action.payload.controller == .encoder) {
      return Dial(animating: false, builder: builder);
    } else {
      return Keypad(animating: false, builder: builder);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeck(
      action: action,
      raster: raster,
      layout: layout,
      client: client,
      child: builder != null
          ? Builder(builder: builder!)
          : _placeholder(
              builder: (context) => ColoredBox(color: Colors.white12, child: Center()),
            ),
    );
  }
}
