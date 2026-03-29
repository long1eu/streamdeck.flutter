part of '../../streamdeck_flutter.dart';

class Dial extends StatefulWidget {
  const Dial({super.key, required this.animating, required this.child});

  final bool animating;
  final Widget child;

  @override
  State<Dial> createState() => _DialState();
}

class _DialState extends State<Dial> with _StreamDeckActionRegistrationMixin {
  StreamSubscription<sd.WillAppearEvent>? _layoutSub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final action = StreamDeck.actionOf(context);
    if (action == null) return;

    _layoutSub ??= StreamDeck.clientOf(context)
        .eventsFor(action.context)
        .whereType<sd.WillAppearEvent>()
        .take(1)
        .listen((event) {
          if (mounted) {
            StreamDeck.clientOf(
              context,
            ).setFeedbackLayout(context: event.context, layout: 'assets/layouts/canvas.json');
          }
        });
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
    final keysHeight = layout.keyRows * layout.keySize;
    return Positioned(
      left: col * layout.touchSlotWidth,
      top: keysHeight,
      width: layout.touchSlotWidth,
      height: layout.touchHeight,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(size: Size(layout.touchSlotWidth, layout.touchHeight)),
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
