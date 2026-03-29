part of '../streamdeck_flutter.dart';

class _FpsOverlay extends StatefulWidget {
  const _FpsOverlay();

  @override
  State<_FpsOverlay> createState() => _FpsOverlayState();
}

class _FpsOverlayState extends State<_FpsOverlay> {
  StreamSubscription<ActionFrame>? _sub;
  Timer? _timer;
  int _count = 0;
  int _fps = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_sub == null) {
      final action = StreamDeck.actionOf(context)!;
      final raster = StreamDeck.rasterOf(context);

      _sub = raster.frames.where((task) => task.action.context == action.context).listen((_) => _count++);
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() {
          _fps = _count;
          _count = 0;
        });
      });
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(4)),
      child: Text(
        '$_fps',
        style: const TextStyle(
          color: Colors.redAccent,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.none,
        ),
      ),
    );
  }
}
