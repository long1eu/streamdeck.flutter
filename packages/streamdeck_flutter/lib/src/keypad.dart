import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/fps.dart';
import 'package:streamdeck_flutter/src/registration.dart';

class Keypad extends StatefulWidget {
  const Keypad({super.key, this.animating = false, required this.child});

  final bool animating;
  final Widget child;

  @override
  State<Keypad> createState() => _KeypadState();
}

class _KeypadState extends State<Keypad> with StreamDeckActionRegistrationMixin {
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
      left: layout.keyMarginLeft + col * (layout.keySize + layout.keyGap),
      top: layout.keyMarginTop + row * (layout.keySize + layout.keyGap),
      width: layout.keySize,
      height: layout.keySize,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white24, width: 2),
          borderRadius: BorderRadius.circular(layout.keyBorderRadius),
        ),
        clipBehavior: Clip.antiAlias,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(size: Size(layout.keySize, layout.keySize)),
          child: RepaintBoundary(
            key: boundaryKey,
            child: Stack(
              children: [
                Positioned.fill(child: widget.child),
                if (kDebugMode) const Positioned(right: 2, top: 2, child: FpsOverlay()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
