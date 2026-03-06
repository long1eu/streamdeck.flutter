import 'dart:ui';

/// Events emitted by a [StreamDeckTileController] for key and dial tiles.
///
/// Use exhaustive `switch` on the sealed type to handle all variants.
sealed class StreamDeckEvent {
  const StreamDeckEvent();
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
