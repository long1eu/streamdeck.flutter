import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:streamdeck_flutter/src/context.dart';

/// A [RepaintBoundary] that notifies a callback after its child repaints.
///
/// Used by [Keypad] and [Dial] to tell the raster that new pixels
/// are available for capture — replacing the manual `markDirty()`
/// call in `build()`.
class CaptureBoundary extends SingleChildRenderObjectWidget {
  const CaptureBoundary({super.key, super.child});

  void onPaint(BuildContext context) {
    final raster = StreamDeck.rasterOf(context);
    final action = StreamDeck.actionOf(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      raster.markDirty(action!.context);
    });
  }

  @override
  RenderCaptureBoundary createRenderObject(BuildContext context) {
    return RenderCaptureBoundary(onPaint: () => onPaint(context));
  }

  @override
  void updateRenderObject(BuildContext context, RenderCaptureBoundary renderObject) {
    renderObject.onPaint = () => onPaint(context);
  }
}

class RenderCaptureBoundary extends RenderRepaintBoundary {
  RenderCaptureBoundary({required this.onPaint});

  VoidCallback onPaint;

  /// Changes when anything below this boundary repaints, a nested [RepaintBoundary] included, because
  /// painting always makes new layers. Null before the first paint.
  int? get layerSignature {
    final root = layer;
    return root == null ? null : _signature(root);
  }

  static int _signature(Layer layer) {
    var signature = identityHashCode(layer);
    if (layer is ContainerLayer) {
      for (var child = layer.firstChild; child != null; child = child.nextSibling) {
        signature = Object.hash(signature, _signature(child));
      }
    }
    return signature;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);
    onPaint();
  }
}
