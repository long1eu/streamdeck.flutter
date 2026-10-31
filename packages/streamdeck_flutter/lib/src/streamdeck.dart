import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/binding.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/frame_sender.dart';
import 'package:streamdeck_flutter/src/grid.dart';
import 'package:streamdeck_flutter/src/headless.dart';
import 'package:streamdeck_flutter/src/layout.dart';
import 'package:streamdeck_flutter/src/manifest.dart';
import 'package:streamdeck_flutter/src/raster.dart';
import 'package:streamdeck_flutter/src/tile.dart';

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

/// Runs a Stream Deck plugin from the [args] the Stream Deck app launched it
/// with, rendering headless. Call this from `main`.
///
/// Use [wrap] to put widgets such as a theme or shared state around the plugin.
void runStreamDeckPlugin(List<String> args, {required Manifest manifest, Widget Function(Widget child)? wrap}) {
  HeadlessBinding.ensureInitialized();
  final plugin = StreamDeckPlugin(client: Client(RegistrationParameters.fromArgs(args)), manifest: manifest);
  runHeadless(wrap?.call(plugin) ?? plugin);
}

class StreamDeckPlugin extends StatefulWidget {
  StreamDeckPlugin({
    super.key,
    required this.client,
    required this.manifest,
    @visibleForTesting this.exitProcess = exit,
  }) : assert(() {
         // Validate unique action IDs.
         final ids = manifest.actions.map((a) => a.id).toList();
         final dupes = ids.where((id) => ids.indexOf(id) != ids.lastIndexOf(id)).toSet();
         if (dupes.isNotEmpty) {
           throw FlutterError('Duplicate action IDs: ${dupes.join(', ')}');
         }
         // Validate every action has a builder.
         final missing = manifest.actions.where((a) => a.builder == null).map((a) => a.id);
         if (missing.isNotEmpty) {
           throw FlutterError('Actions missing a builder: ${missing.join(', ')}');
         }
         return true;
       }());

  /// The client for this plugin's connection. The plugin connects and disposes
  /// it.
  final Client client;

  /// The plugin manifest. Each [ManifestAction.builder] renders that action, and
  /// the same action list drives both `manifest.json` and event dispatch.
  final Manifest manifest;

  /// Ends the plugin process when the connection is lost. The Stream Deck app
  /// relaunches the plugin with a fresh port.
  final void Function(int code) exitProcess;

  @override
  State<StreamDeckPlugin> createState() => _StreamDeckPluginState();
}

class _StreamDeckPluginState extends State<StreamDeckPlugin> {
  late final _client = widget.client;
  late final _raster = Raster(pixelRatio: _client.registration.info.devicePixelRatio);
  late final Map<String, ManifestAction> _actionsById = {
    for (final action in widget.manifest.actions) action.id: action,
  };

  late final _sender = FrameSender(_client, mimeType: _raster.mimeType);
  StreamSubscription<Tile>? _frames;
  StreamSubscription<ClientState>? _stateSub;

  bool _disposed = false;
  bool _wasConnected = false;

  /// The `.sdPlugin` bundle this process runs from, or null when it runs
  /// anywhere else (tests, `flutter run`), where nothing should be written.
  Directory? get _pluginDir {
    // Binary is at .sdPlugin/<app>.app/Contents/MacOS/<binary>
    final dir = File(Platform.resolvedExecutable).parent.parent.parent.parent;
    return dir.path.endsWith('.sdPlugin') ? dir : null;
  }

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
        final pluginDir = _pluginDir;
        if (pluginDir == null) return;
        try {
          File('${pluginDir.parent.path}/.vm_service').writeAsStringSync('$uri');
        } on Exception catch (_) {}
      }
    });
  }

  /// Writes manifest.json next to the running binary so the
  /// SD plugin bundle always has an up-to-date manifest.
  void _writeManifest() {
    final pluginDir = _pluginDir;
    if (pluginDir == null) return;
    try {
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
      final output = '${const JsonEncoder.withIndent('  ').convert(cleaned)}\n';

      // Skip write if manifest hasn't changed.
      if (manifestFile.existsSync() && manifestFile.readAsStringSync() == output) {
        _logPlugin.info('Manifest unchanged, skipping write');
        return;
      }

      manifestFile.writeAsStringSync(output);
      _logPlugin.info('Wrote ${manifestFile.path}');
    } on Exception catch (e) {
      _logPlugin.warning('Could not write manifest.json: $e');
    }
  }

  Future<void> _setup() async {
    // Attach the frame consumer first; the connection handler is the single
    // authority that starts/stops capture (on connected/disconnected), so we
    // don't start it here and double up.
    _frames = _raster.frames.listen(_sender.add);

    _logPlugin.info('Listen for Stream Deck connection changes');
    _stateSub = _client.state.listen(_onStateChanged);

    _logPlugin.info('Setting up StreamDeckPlugin...');
    try {
      await _client.connect();
    } on Exception catch (error, stackTrace) {
      _logPlugin.severe('Connection failed: ', error, stackTrace);
      widget.exitProcess(1);
      return;
    }
    _logPlugin.info('Connected: ${_client.registration.info}');
  }

  void _onStateChanged(ClientState state) {
    switch (state) {
      case ClientState.disconnected:
        _logPlugin.warning('Stream Deck disconnected, stopping capture');
        _raster.stop();
        _sender.clear();
        if (_wasConnected) widget.exitProcess(1);
      case ClientState.connected:
        _logPlugin.info('Stream Deck connected, starting capture');
        _wasConnected = true;
        _raster.start();
      case ClientState.connecting:
        break;
    }
  }

  @override
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _stateSub?.cancel();
    _frames?.cancel();
    _sender.dispose();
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
            _client.actions,
            (Map<String, DeviceInfo> d, Map<String, ActionInfo> a) => (d, buildGrid(a, d)),
          ),
          initialData: (const <String, DeviceInfo>{}, const <String, List<ActionInfo>>{}),
          builder: (context, snapshot) {
            final (devices, grid) = snapshot.data!;

            final sections = <Widget>[];
            for (final entry in grid.entries) {
              final device = devices[entry.key]!;
              final layout = Layout.fromDevice(device);
              if (layout == null) continue;

              sections.add(
                StreamDeckDeviceWidget(
                  device: device,
                  layout: layout,
                  actions: entry.value,
                  raster: _raster,
                  client: _client,
                  actionsById: _actionsById,
                ),
              );
            }

            return Wrap(children: sections);
          },
        ),
      ),
    );
  }
}

class StreamDeckDeviceWidget extends StatelessWidget {
  const StreamDeckDeviceWidget({
    super.key,
    required this.device,
    required this.layout,
    required this.actions,
    required this.raster,
    required this.client,
    required this.actionsById,
  });

  final DeviceInfo device;
  final Layout layout;
  final List<ActionInfo> actions;
  final Raster raster;
  final Client client;
  final Map<String, ManifestAction> actionsById;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: layout.width,
      margin: const EdgeInsets.all(16),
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
              style: const TextStyle(color: Colors.white54, fontSize: 14),
            ),
          ),
          const Divider(color: Colors.white54),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: layout.width,
                height: layout.height,
                child: ColoredBox(
                  color: Colors.black,
                  child: CustomMultiChildLayout(
                    delegate: _DeviceGridDelegate(layout, actions.toList()),
                    children: [
                      for (final action in actions)
                        LayoutId(
                          id: action.context,
                          child: StreamDeck(
                            key: ValueKey(action.context),
                            action: action,
                            raster: raster,
                            layout: layout,
                            client: client,
                            child: action.context.contains('empty')
                                ? DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: Colors.white12,
                                      borderRadius: action.payload.controller == .encoder
                                          ? null
                                          : BorderRadius.circular(8),
                                    ),
                                  )
                                : Builder(
                                    builder: (context) =>
                                        actionsById[action.id]?.builder?.call(context) ?? const SizedBox.shrink(),
                                  ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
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
    final totalW = size.width;
    final touchW = layout.touchWidth;
    final keyW = layout.keyWidth;

    // Encoder gap: distribute encoders evenly across the full width.
    final encoderGap = layout.hasEncoders && layout.encoders > 0
        ? (totalW - touchW * layout.encoders) / (layout.encoders + 1)
        : 0.0;

    // Key gap: distribute keys evenly across the full width.
    final keyGap = layout.columns > 0 ? (totalW - keyW * layout.columns) / (layout.columns + 1) : 0.0;

    // Total height of keys area, encoder strip sits below.
    final encoderH = layout.hasEncoders ? layout.touchHeight : 0.0;
    final keysAreaH = size.height - encoderH;
    final keyRowGap = layout.rows > 0 ? (keysAreaH - layout.keyHeight * layout.rows) / (layout.rows + 1) : 0.0;

    for (final action in actions) {
      final id = action.context;
      if (!hasChild(id)) continue;

      final col = action.payload.coordinates.column;
      final row = action.payload.coordinates.row;

      if (action.payload.controller == .encoder) {
        layoutChild(id, BoxConstraints.tight(Size(layout.touchWidth, layout.touchHeight)));
        final x = encoderGap + col * (touchW + encoderGap);
        final y = keysAreaH;
        positionChild(id, Offset(x, y));
      } else {
        layoutChild(id, BoxConstraints.tight(Size(layout.keyWidth, layout.keyHeight)));
        final x = keyGap + col * (keyW + keyGap);
        final y = keyRowGap + row * (layout.keyHeight + keyRowGap);
        positionChild(id, Offset(x, y));
      }
    }
  }

  @override
  bool shouldRelayout(_DeviceGridDelegate oldDelegate) {
    return layout != oldDelegate.layout || actions != oldDelegate.actions;
  }
}
