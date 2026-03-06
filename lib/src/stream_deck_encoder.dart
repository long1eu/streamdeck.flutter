part of '../streamdeck_flutter.dart';

class StreamDeckEncoder extends StatefulWidget {
  const StreamDeckEncoder({
    super.key,
    required this.context,
    required this.col,
    this.animating = false,
    this.onCreated,
    required this.child,
  });

  final String context;
  final int col;
  final bool animating;
  final ValueChanged<StreamDeckActionController>? onCreated;
  final Widget child;

  @override
  State<StreamDeckEncoder> createState() => _StreamDeckEncoderState();
}

class _StreamDeckEncoderState extends State<StreamDeckEncoder> with _StreamDeckActionRegistrationMixin {
  @override
  String get actionContextId => widget.context;

  @override
  bool get actionAnimating => widget.animating;

  @override
  ValueChanged<StreamDeckActionController>? get onActionCreated => widget.onCreated;

  @override
  void initState() {
    super.initState();

    ensureController().events.listen((event) {
      if (event is WillAppearEvent) {
        scope?.client.setFeedbackLayout(
          context: widget.context,
          layout: 'assets/layouts/canvas.json',
        );
      }
    });
  }

  @override
  void didUpdateWidget(StreamDeckEncoder oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  @override
  Widget build(BuildContext context) {
    final l = layout;
    return Positioned(
      left: widget.col * l.touchSlotWidth,
      top: l.touchTop,
      width: l.touchSlotWidth,
      height: l.touchHeight,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          size: Size(l.touchSlotWidth, l.touchHeight),
        ),
        child: RepaintBoundary(key: boundaryKey, child: widget.child),
      ),
    );
  }
}
