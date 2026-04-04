import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/fps.dart';
import 'package:streamdeck_flutter/src/registration.dart';

class Dial extends StatefulWidget {
  const Dial({super.key, required this.animating, required this.child});

  final bool animating;
  final Widget child;

  @override
  State<Dial> createState() => _DialState();
}

class _DialState extends State<Dial> with StreamDeckActionRegistrationMixin, StreamDeckMixin {
  final CompositeSubscription _subs = CompositeSubscription();

  @override
  void initState() {
    super.initState();

    client
        .eventsFor()
        .whereType<ActionInfo>()
        .where((_) => mounted)
        .take(1)
        .listen((_) => client.setFeedbackLayout(layout: 'res/layouts/canvas.json'))
        .addTo(_subs);
  }

  @override
  void didUpdateWidget(Dial oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  @override
  void dispose() {
    _subs.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final layout = StreamDeck.layoutOf(context);
    final action = StreamDeck.actionOf(context)!;

    final col = action.payload.coordinates.column;
    final keysHeight =
        layout.keyMarginTop + layout.keyRows * layout.keySize + (layout.keyRows - 1) * layout.keyGap + layout.keyGap;
    return Positioned(
      left: layout.keyMarginLeft + col * layout.touchSlotWidth,
      top: keysHeight,
      width: layout.touchSlotWidth,
      height: layout.touchHeight,
      child: Container(
        decoration: BoxDecoration(border: Border.all(color: Colors.white24, width: 2)),
        clipBehavior: Clip.hardEdge,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(size: Size(layout.touchSlotWidth, layout.touchHeight)),
          child: RepaintBoundary(
            key: boundaryKey,
            child: DefaultTextStyle(
              style: TextStyle(color: action.payload.state == 0 ? Colors.green : Colors.red),
              child: Stack(
                children: [
                  Positioned.fill(child: widget.child),
                  if (kDebugMode) const Positioned(right: 2, top: 2, child: FpsOverlay()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
