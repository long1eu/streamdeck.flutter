part of '../streamdeck_flutter.dart';

class StreamDeckKeypad extends StatefulWidget implements ActionWidget {
  const StreamDeckKeypad({
    super.key,
    required this.action,
    this.animating = false,
    this.onCreated,
    required this.child,
  });

  final bool animating;
  @override
  final ActionContext action;
  final ValueChanged<StreamDeckActionController>? onCreated;
  final Widget child;

  @override
  State<StreamDeckKeypad> createState() => _StreamDeckKeypadState();
}

class _StreamDeckKeypadState extends State<StreamDeckKeypad> with _StreamDeckActionRegistrationMixin {
  static int _nextPointer = 1;
  int? _activePointer;

  @override
  bool get actionAnimating => widget.animating;

  @override
  ValueChanged<StreamDeckActionController>? get onActionCreated => widget.onCreated;

  @override
  void initState() {
    super.initState();
    ensureController().events.listen((event) {
      if (event is sd.KeyDownEvent) {
        _injectPointerDown();
      } else if (event is sd.KeyUpEvent) {
        _injectPointerUp();
      }
    });
  }

  @override
  void didUpdateWidget(StreamDeckKeypad oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  void _injectPointerDown() {
    if (_activePointer != null) {
      _injectPointerUp();
    }
    final pointer = _nextPointer++;
    _activePointer = pointer;
    final center = layout.keyCenter(widget.action.payload.coordinates.column, widget.action.payload.coordinates.row);
    final event = PointerDownEvent(pointer: pointer, position: center, kind: PointerDeviceKind.touch);
    GestureBinding.instance.handlePointerEvent(event);
    markDirty();
  }

  void _injectPointerUp() {
    final pointer = _activePointer;
    if (pointer == null) {
      return;
    }
    _activePointer = null;
    final center = layout.keyCenter(widget.action.payload.coordinates.column, widget.action.payload.coordinates.row);
    final event = PointerUpEvent(pointer: pointer, position: center, kind: PointerDeviceKind.touch);
    GestureBinding.instance.handlePointerEvent(event);
    markDirty();
  }

  @override
  Widget build(BuildContext context) {
    final l = layout;
    final origin = l.keyOrigin(widget.action.payload.coordinates.column, widget.action.payload.coordinates.row);
    return Positioned(
      left: origin.dx,
      top: origin.dy,
      width: l.keySize,
      height: l.keySize,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(size: Size(l.keySize, l.keySize)),
        child: RepaintBoundary(key: boundaryKey, child: widget.child),
      ),
    );
  }
}
