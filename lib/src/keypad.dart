part of '../streamdeck_flutter.dart';

class StreamDeckKeypad extends StatefulWidget {
  const StreamDeckKeypad({super.key, this.animating = false, required this.child, this.onCreate});

  final bool animating;
  final Widget child;
  final ValueChanged<StreamDeckActionController>? onCreate;

  @override
  State<StreamDeckKeypad> createState() => _StreamDeckKeypadState();
}

class _StreamDeckKeypadState extends State<StreamDeckKeypad> with _StreamDeckActionRegistrationMixin {
  @override
  _OnCreate? get _onCreate => widget.onCreate;

  @override
  void didUpdateWidget(StreamDeckKeypad oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  @override
  Widget build(BuildContext context) {
    final layout = StreamDeck.layoutOf(context)!;
    final action = StreamDeck.actionOf(context)!;
    final origin = layout.keyOrigin(action.payload.coordinates.column, action.payload.coordinates.row);
    return Positioned(
      left: origin.dx,
      top: origin.dy,
      width: layout.keySize,
      height: layout.keySize,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(size: Size(layout.keySize, layout.keySize)),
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
                  child: _FpsOverlay(contextId: action.context, raster: StreamDeck.rasterOf(context)!),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
