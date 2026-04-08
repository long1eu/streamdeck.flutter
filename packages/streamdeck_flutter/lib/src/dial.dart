import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/src/capture_boundary.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/fps.dart';
import 'package:streamdeck_flutter/src/registration.dart';

class Dial extends StatefulWidget {
  const Dial({super.key, required this.animating, required this.builder});

  final bool animating;
  final WidgetBuilder builder;

  @override
  State<Dial> createState() => _DialState();
}

class _DialState extends State<Dial> with StreamDeckActionRegistrationMixin, StreamDeckMixin {
  @override
  void didUpdateWidget(Dial oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  @override
  Widget build(BuildContext context) {
    final layout = StreamDeck.layoutOf(context);
    final action = StreamDeck.actionOf(context)!;

    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.white24, width: 2)),
      clipBehavior: Clip.hardEdge,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(size: Size(layout.touchSlotWidth, layout.touchHeight)),
        child: CaptureBoundary(
          key: boundaryKey,
          onPaint: markDirty,
          child: DefaultTextStyle(
            style: TextStyle(color: action.payload.state == 0 ? Colors.green : Colors.red),
            child: Stack(
              children: [
                Positioned.fill(child: Builder(builder: widget.builder)),
                if (kDebugMode) const Positioned(right: 2, top: 2, child: FpsOverlay()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
