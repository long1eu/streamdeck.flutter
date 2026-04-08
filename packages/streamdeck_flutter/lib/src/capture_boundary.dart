import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A [RepaintBoundary] that notifies a callback after its child repaints.
///
/// Used by [Keypad] and [Dial] to tell the raster that new pixels
/// are available for capture — replacing the manual `markDirty()`
/// call in `build()`.
class CaptureBoundary extends SingleChildRenderObjectWidget {
  const CaptureBoundary({super.key, required this.onPaint, super.child});

  final VoidCallback onPaint;

  @override
  RenderCaptureBoundary createRenderObject(BuildContext context) {
    return RenderCaptureBoundary(onPaint: onPaint);
  }

  @override
  void updateRenderObject(BuildContext context, RenderCaptureBoundary renderObject) {
    renderObject.onPaint = onPaint;
  }
}

class RenderCaptureBoundary extends RenderRepaintBoundary {
  RenderCaptureBoundary({required this.onPaint});

  VoidCallback onPaint;

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);
    onPaint();
  }
}
