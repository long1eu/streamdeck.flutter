import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/src/action_registration_widget.dart';
import 'package:streamdeck_flutter/src/capture_boundary.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class Dial extends StatefulWidget {
  const Dial({super.key, this.animating = false, required this.builder});

  final bool animating;
  final WidgetBuilder builder;

  @override
  State<Dial> createState() => _DialState();
}

class _DialState extends State<Dial> with StreamDeckMixin {
  final GlobalKey boundaryKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ActionRegistrationWidget(
      animating: widget.animating,
      boundaryKey: boundaryKey,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.white24, width: 2)),
          clipBehavior: Clip.hardEdge,
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(size: Size(layout.touchSlotWidth, layout.touchHeight)),
            child: CaptureBoundary(
              key: boundaryKey,
              onPaint: () {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) raster.markDirty(action!.context);
                });
              },
              child: DefaultTextStyle(
                style: TextStyle(color: action!.payload.state == 0 ? Colors.green : Colors.red),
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
      }, //
    );
  }
}
