part of '../streamdeck_flutter.dart';

class _FpsOverlay extends StatefulWidget {
  const _FpsOverlay({required this.contextId, required this.raster});

  final String contextId;
  final RasterService raster;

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
    _sub = widget.raster.frames
        .where((task) => task.context.context == widget.contextId)
        .listen((_) => _count++);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _fps = _count;
        _count = 0;
      });
    });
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
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$_fps',
        style: const TextStyle(
          color: Colors.redAccent ,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.none,
        ),
      ),
    );
  }
}
