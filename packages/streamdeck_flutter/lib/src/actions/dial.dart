part of '../../streamdeck_flutter.dart';

class Dial extends StatefulWidget {
  const Dial({super.key, required this.animating, required this.child});

  final bool animating;
  final Widget child;

  @override
  State<Dial> createState() => _DialState();
}

class _DialState extends State<Dial> with _StreamDeckActionRegistrationMixin, StreamDeckMixin {
  StreamSubscription<ActionInfo>? _layoutSub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _layoutSub ??= client.events
        .whereType<ActionInfo>()
        .take(1)
        .where((_) => mounted)
        .listen((_) => client.setFeedbackLayout(layout: 'assets/layouts/canvas.json'));
  }

  @override
  void didUpdateWidget(Dial oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  @override
  void dispose() {
    _layoutSub?.cancel();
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
