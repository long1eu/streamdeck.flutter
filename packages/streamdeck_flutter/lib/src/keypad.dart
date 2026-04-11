import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/src/action_registration_widget.dart';
import 'package:streamdeck_flutter/src/capture_boundary.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class Keypad extends StatefulWidget {
  const Keypad({super.key, this.animating = false, required this.builder});

  final bool animating;
  final WidgetBuilder builder;

  @override
  State<Keypad> createState() => _KeypadState();
}

class _KeypadState extends State<Keypad> {
  final GlobalKey boundaryKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final layout = StreamDeck.layoutOf(context);
    final raster = StreamDeck.rasterOf(context);
    final action = StreamDeck.actionOf(context)!;
    return ActionRegistrationWidget(
      animating: widget.animating,
      boundaryKey: boundaryKey,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white24, width: 2),
            borderRadius: BorderRadius.circular(layout.keyBorderRadius),
          ),
          clipBehavior: Clip.antiAlias,
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(size: Size(layout.keySize, layout.keySize)),
            child: CaptureBoundary(
              key: boundaryKey,
              onPaint: () {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) raster.markDirty(action.context);
                });
              },
              child: Stack(
                children: [
                  Positioned.fill(child: Builder(builder: widget.builder)),
                  if (kDebugMode) const Positioned(right: 2, top: 2, child: FpsOverlay()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
