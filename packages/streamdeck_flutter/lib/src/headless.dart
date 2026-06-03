import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:streamdeck_flutter/src/streamdeck.dart';

/// Mounts [app] in a detached render tree and renders it fully headless — no
/// on-screen window or [FlutterView] composition required. The Stream Deck
/// tiles are captured from this tree (see `Raster`), so the host window can be
/// hidden entirely (`orderOut`).
///
/// Use this instead of [runWidget]/`runApp` for a Stream Deck plugin.
///
/// The tree is attached to the binding's own [BuildOwner] (so `GlobalKey`
/// lookups used for per-tile capture resolve), but to its own [PipelineOwner]
/// and [RenderView] which are flushed on every frame the binding pumps.
void runHeadless(Widget app, {Size canvas = const Size(3200, 3200)}) {
  StreamDeckPlugin.headless = true;
  final binding = WidgetsFlutterBinding.ensureInitialized();
  final view = ui.PlatformDispatcher.instance.implicitView;
  if (view == null) {
    throw StateError('runHeadless requires an implicit FlutterView');
  }

  final dpr = view.devicePixelRatio;
  final pipelineOwner = PipelineOwner();
  final renderView = RenderView(
    view: view,
    configuration: ViewConfiguration(
      physicalConstraints: BoxConstraints.tight(canvas * dpr),
      logicalConstraints: BoxConstraints.tight(canvas),
      devicePixelRatio: dpr,
    ),
  );
  pipelineOwner.rootNode = renderView;
  renderView.prepareInitialFrame();

  // runApp's View normally provides MediaQuery; supply one for the detached
  // tree so widgets that read MediaQuery.of (e.g. Keypad/Dial) work.
  final rootElement = RenderObjectToWidgetAdapter<RenderBox>(
    container: renderView,
    child: MediaQuery(data: MediaQueryData.fromView(view), child: app),
  ).attachToRenderTree(binding.buildOwner!);

  // Drive the detached pipeline on every frame the binding pumps (tickers and
  // dirty widgets schedule frames; HeadlessBinding pumps them on hidden
  // windows). The binding's own drawFrame is a no-op since there is no
  // runApp root, so we own the full build → layout → paint sequence here.
  binding.addPersistentFrameCallback((_) {
    binding.buildOwner!.buildScope(rootElement);
    pipelineOwner.flushLayout();
    pipelineOwner.flushCompositingBits();
    pipelineOwner.flushPaint();
    binding.buildOwner!.finalizeTree();
  });

  binding.scheduleWarmUpFrame();
}
