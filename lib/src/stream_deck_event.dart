import 'dart:ui';

/// Events emitted by a [StreamDeckActionController] for key and dial actions.
///
/// Use exhaustive `switch` on the sealed type to handle all variants.
sealed class StreamDeckEvent {
  const StreamDeckEvent();
}

// --- Lifecycle events ---

final class WillAppearEvent extends StreamDeckEvent {
  const WillAppearEvent(this.settings);

  final Map<String, dynamic> settings;
}

final class WillDisappearEvent extends StreamDeckEvent {
  const WillDisappearEvent();
}

// --- Key events ---

final class KeyDownEvent extends StreamDeckEvent {
  const KeyDownEvent();
}

final class KeyUpEvent extends StreamDeckEvent {
  const KeyUpEvent();
}

// --- Dial events ---

final class DialRotateEvent extends StreamDeckEvent {
  const DialRotateEvent(this.ticks);

  final int ticks;
}

final class DialDownEvent extends StreamDeckEvent {
  const DialDownEvent();
}

final class DialUpEvent extends StreamDeckEvent {
  const DialUpEvent();
}

final class TouchTapEvent extends StreamDeckEvent {
  const TouchTapEvent(this.position);

  final Offset position;
}

// --- Property Inspector events ---

final class SendToPluginEvent extends StreamDeckEvent {
  const SendToPluginEvent(this.payload);

  final Map<String, dynamic> payload;
}
