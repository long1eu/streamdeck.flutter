part of '../streamdeck_flutter.dart';

final _logPlugin = Logger('StreamDeckPlugin');

typedef ActionWidgetBuilder = Widget Function(BuildContext context, ActionInfo action);

class StreamDeckPlugin extends StatefulWidget {
  const StreamDeckPlugin({
    super.key,
    required this.setup,
    this.layout = const StreamDeckLayout.sdPlus(),
    this.maxReconnectAttempts = 5,
    this.maxFps = 10,
    this.deviceId,
    required this.builder,
  });

  final PluginSetup setup;
  final StreamDeckLayout layout;
  final int maxReconnectAttempts;
  final int maxFps;
  final String? deviceId;
  final Map<String, ActionWidgetBuilder> builder;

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
    _setup();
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
    _logPlugin.fine('Sending [${event.context.type.name}] for context ${event.context.context}');
    if (event.context.type == ActionType.keypad) {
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
    return StreamDeckScope(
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
                  var contexts = snapshot.data!;

                  if (widget.deviceId != null) {
                    contexts = Map.fromEntries(
                      contexts.entries.where((value) => value.value.device == widget.deviceId),
                    );
                  }

                  return Stack(
                    children: [
                      for (final action in contexts.values)
                        StreamDesk(
                          info: action,
                          raster: _raster,
                          layout: layout,
                          client: _client,
                          child:
                              widget.builder[action.action]?.call(context, action) ??
                              SizedBox(child: Text('No builder for action: ${action.action}')),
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
