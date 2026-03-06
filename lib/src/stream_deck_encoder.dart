import 'package:flutter/widgets.dart';
import 'package:streamdeck_flutter/src/action_registration_mixin.dart';
import 'package:streamdeck_flutter/src/stream_deck_action_controller.dart';
import 'package:streamdeck_flutter/src/stream_deck_event.dart';

class StreamDeckEncoder extends StatefulWidget {
  const StreamDeckEncoder({
    super.key,
    required this.context,
    required this.col,
    this.continuous = false,
    this.onCreated,
    required this.child,
  });

  final String context;
  final int col;
  final bool continuous;
  final ValueChanged<StreamDeckActionController>? onCreated;
  final Widget child;

  @override
  State<StreamDeckEncoder> createState() => _StreamDeckEncoderState();
}

class _StreamDeckEncoderState extends State<StreamDeckEncoder> with ActionRegistrationMixin {
  @override
  String get tileContextId => widget.context;

  @override
  bool get tileContinuous => widget.continuous;

  @override
  ValueChanged<StreamDeckActionController>? get onTileCreated => widget.onCreated;

  @override
  void didUpdateWidget(StreamDeckEncoder oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateTileContinuous(oldWidget.continuous);
  }

  @override
  void onTileEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>? ?? {};
    final controller = ensureController();

    switch (event) {
      case 'willAppear':
        updateRegistration();
        final sdLayout = scope?.encoderLayout;
        if (sdLayout != null) {
          scope!.client.setFeedbackLayout(context: widget.context, layout: sdLayout);
        }
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        controller.updateSettings(settings);
      case 'dialRotate':
        final ticks = (payload['ticks'] as num?)?.toInt() ?? 0;
        controller.addEvent(DialRotateEvent(ticks));
        markDirty();
      case 'dialDown':
        controller.addEvent(const DialDownEvent());
        markDirty();
      case 'dialUp':
        controller.addEvent(const DialUpEvent());
        markDirty();
      case 'touchTap':
        final tapPos = payload['tapPos'] as List<dynamic>?;
        final l = layout;
        final pos = tapPos != null && tapPos.length >= 2
            ? Offset((tapPos[0] as num).toDouble(), (tapPos[1] as num).toDouble())
            : l.touchCenter();
        controller.addEvent(TouchTapEvent(pos));
        markDirty();
      case 'didReceiveSettings':
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        controller.updateSettings(settings);
      case 'sendToPlugin':
        controller.addEvent(SendToPluginEvent(payload));
      case 'willDisappear':
        unregister();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = layout;
    return Positioned(
      left: widget.col * l.touchSlotWidth,
      top: l.touchTop,
      width: l.touchSlotWidth,
      height: l.touchHeight,
      child: RepaintBoundary(key: boundaryKey, child: widget.child),
    );
  }
}
