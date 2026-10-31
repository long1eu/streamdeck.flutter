import 'dart:typed_data';

/// One physical control on the simulated Stream Deck +: a key, or a dial with its strip of touchscreen.
class Slot {
  Slot.key({required this.column, required this.row}) : isEncoder = false;

  Slot.encoder({required this.column}) : row = 0, isEncoder = true;

  final int column;
  final int row;
  final bool isEncoder;

  String get id => isEncoder ? 'encoder-$column' : 'key-$column-$row';

  String get controller => isEncoder ? 'Encoder' : 'Keypad';

  /// The placed action's UUID, or null for an empty slot.
  String? action;

  /// The context ID that identifies the placed action to the plugin.
  String? context;

  Map<String, Object?> settings = {};
  int state = 0;

  /// The size a full-resolution image has on a Stream Deck +.
  (int, int) get displaySize => isEncoder ? const (200, 100) : const (120, 120);

  /// The latest encoded image the plugin sent.
  Uint8List? image;

  /// The latest image's size in pixels, when it is a PNG.
  (int, int)? imageSize;

  /// How many images the plugin has sent since it was placed or started.
  int frames = 0;
  String? title;

  /// `alert` or `ok` while one of those overlays is showing.
  String? flash;
  Map<String, Object?> triggerDescription = {};

  bool get isPlaced => context != null;

  /// Forgets what the plugin drew, as happens when the plugin stops.
  void clearDisplay() {
    image = null;
    imageSize = null;
    frames = 0;
    title = null;
    flash = null;
    triggerDescription = {};
  }

  void clearPlacement() {
    clearDisplay();
    action = null;
    context = null;
    settings = {};
    state = 0;
  }

  Map<String, Object?> toPersisted() => {'action': action, 'context': context, 'settings': settings, 'state': state};

  void restore(Map<String, dynamic> json) {
    action = json['action'] as String?;
    context = json['context'] as String?;
    settings = (json['settings'] as Map<String, dynamic>?) ?? {};
    state = json['state'] as int? ?? 0;
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'controller': controller,
    'action': action,
    'context': context,
    'settings': settings,
    'state': state,
    'frames': frames,
    'hasImage': image != null,
    'imageBytes': image?.length ?? 0,
    'imageSize': imageSize == null ? null : '${imageSize!.$1}x${imageSize!.$2}',
    'title': title,
    'flash': flash,
    'triggerDescription': triggerDescription,
  };
}
