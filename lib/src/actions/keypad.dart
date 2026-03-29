part of '../../streamdeck_flutter.dart';

class Keypad extends StatefulWidget {
  const Keypad({super.key, this.animating = false, required this.child});

  final bool animating;
  final Widget child;

  @override
  State<Keypad> createState() => _KeypadState();
}

class _KeypadState extends State<Keypad> with _StreamDeckActionRegistrationMixin {
  @override
  void didUpdateWidget(Keypad oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  @override
  Widget build(BuildContext context) {
    final layout = StreamDeck.layoutOf(context);
    final action = StreamDeck.actionOf(context)!;
    final col = action.payload.coordinates.column;
    final row = action.payload.coordinates.row;
    return Positioned(
      left: col * layout.keySize,
      top: row * layout.keySize,
      width: layout.keySize,
      height: layout.keySize,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(size: Size(layout.keySize, layout.keySize)),
        child: RepaintBoundary(
          key: boundaryKey,
          child: Container(
            decoration: kDebugMode ? BoxDecoration(border: Border.all(color: Colors.green)) : null,
            child: Stack(
              children: [
                Positioned.fill(child: widget.child),
                if (kDebugMode) const Positioned(right: 2, top: 2, child: _FpsOverlay()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
