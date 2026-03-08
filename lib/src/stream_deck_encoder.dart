part of '../streamdeck_flutter.dart';

class StreamDeckEncoder extends StatefulWidget {
  const StreamDeckEncoder({super.key, required this.animating, required this.child, this.onCreate});

  final bool animating;
  final Widget child;
  final ValueChanged<StreamDeckActionController>? onCreate;

  @override
  State<StreamDeckEncoder> createState() => _StreamDeckEncoderState();
}

class _StreamDeckEncoderState extends State<StreamDeckEncoder> with _StreamDeckActionRegistrationMixin {
  StreamSubscription<sd.WillAppearEvent>? _layoutSub;

  @override
  _OnCreate? get _onCreate => widget.onCreate;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _layoutSub ??= controller.events.whereType<sd.WillAppearEvent>().take(1).listen((event) {
      StreamDesk.clientOf(context)!.setFeedbackLayout(context: event.context, layout: 'assets/layouts/canvas.json');
    });
  }

  @override
  void didUpdateWidget(StreamDeckEncoder oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  @override
  void dispose() {
    _layoutSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final layout = StreamDesk.layoutOf(context)!;
    final action = StreamDesk.actionOf(context)!;

    final column = action.payload.coordinates.column;
    return Positioned(
      left: column * layout.touchSlotWidth,
      top: layout.touchTop,
      width: layout.touchSlotWidth,
      height: layout.touchHeight,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(size: Size(layout.touchSlotWidth, layout.touchHeight)),
        child: RepaintBoundary(
          key: boundaryKey,
          child: Container(
            decoration: BoxDecoration(border: Border.all(color: Colors.green)),
            child: Stack(
              children: [
                Positioned.fill(child: widget.child),
                Positioned(
                  right: 2,
                  top: 2,
                  child: _FpsOverlay(contextId: action.context, raster: StreamDesk.rasterOf(context)!),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
