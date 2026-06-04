import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/aurora.dart';
import 'package:streamdeck_flutter_example/widgets/calibration.dart';
import 'package:streamdeck_flutter_example/widgets/pulse.dart';
import 'package:streamdeck_flutter_example/widgets/starfield.dart';

/// One shared clock for every panorama tile, so instances mounted at different
/// times animate in lockstep and the whole panel reads as a single image.
final Stopwatch _clock = Stopwatch()..start();

/// Builds the painter for a panorama tile, given the tile's rectangle inside
/// the full-device canvas, that canvas's size, and the shared elapsed time.
typedef PanoramaPainterBuilder = CustomPainter Function(Rect tileRect, Size worldSize, double ms);

const String _defaultStyle = 'aurora';

/// Selectable device-wide styles, keyed by the value stored in `style`.
final Map<String, PanoramaPainterBuilder> kPanoramaStyles = {
  'aurora': (rect, world, ms) => AuroraPainter(tileRect: rect, worldSize: world, ms: ms),
  'starfield': (rect, world, ms) => StarfieldPainter(tileRect: rect, worldSize: world, ms: ms),
  'pulse': (rect, world, ms) => PulsePainter(tileRect: rect, worldSize: world, ms: ms),
  'calibration': (rect, world, ms) => CalibrationPainter(tileRect: rect, worldSize: world, ms: ms),
};

// --- Physical panel geometry -------------------------------------------------
// `Layout` packs a "preview" canvas (keys stretched to the strip width, dial
// segments gapped, and key:dial sized by their logical capture ratio 118:200).
// That's fine for a horizontal gradient but breaks radial styles. So the
// panorama models the device's real proportions, measured off the Stream Deck
// preview: key gaps ≈ 0.3 of a key, the dial strip is one contiguous bar the
// same width as the key row, and each dial keeps its 2:1 aspect. Each painter
// then scales its capture down to this real footprint (clip → scale → translate).
// Tune these ratios by eye if a device's spacing differs.
const double _hGap = 0.30; // key horizontal gap (× keyWidth)
const double _vGap = 0.30; // key row gap (× keyHeight)
const double _topMargin = 0.30; // above the top key row (× keyHeight)
const double _keysToStrip = 0.35; // between the keys and the dial strip (× keyHeight)

double _keyPitchY(Layout l) => l.keyHeight * (1 + _vGap);
double _keyRowWidth(Layout l) => l.cols * l.keyWidth + (l.cols - 1) * _hGap * l.keyWidth;
// Native dial sizes (drawn at scale 1, so grid squares match the keys). The
// strip is one contiguous bar.
double _stripWidth(Layout l) => l.hasEncoders ? l.touchWidth * l.encoders : _keyRowWidth(l);
double _worldWidth(Layout l) => math.max(_keyRowWidth(l), _stripWidth(l));
double _keyPitchX(Layout l) =>
    l.hasEncoders && l.encoders == l.cols ? l.touchWidth : l.keyWidth * (1 + _hGap); // key over its dial column
double _keyInset(Layout l) => (_worldWidth(l) - (_keyPitchX(l) * (l.cols - 1) + l.keyWidth)) / 2;
double _keysAreaHeight(Layout l) => _topMargin * l.keyHeight + (l.rows - 1) * _keyPitchY(l) + l.keyHeight;

/// Size of the full-device virtual canvas the tiles slice into.
Size panoramaWorld(Layout l) {
  final h = _keysAreaHeight(l) + (l.hasEncoders ? _keysToStrip * l.keyHeight + l.touchHeight : 0);
  return Size(_worldWidth(l), h);
}

/// The rectangle this tile occupies inside [panoramaWorld].
Rect tileWorldRect(Layout l, bool isEncoder, int col, int row) {
  if (isEncoder) {
    final stripInset = (_worldWidth(l) - _stripWidth(l)) / 2;
    final y = _keysAreaHeight(l) + _keysToStrip * l.keyHeight;
    return Rect.fromLTWH(stripInset + col * l.touchWidth, y, l.touchWidth, l.touchHeight);
  }
  final x = _keyInset(l) + col * _keyPitchX(l);
  final y = _topMargin * l.keyHeight + row * _keyPitchY(l);
  return Rect.fromLTWH(x, y, l.keyWidth, l.keyHeight);
}

/// A single device-wide animation that works on both keys and dials. Each
/// instance paints only its slice of one big canvas, so dropping it on every
/// key and dial yields one continuous, synchronized image panning across the
/// whole device. The style (Aurora / Starfield / Pulse) is chosen in the
/// inspector.
class PanoramaAction extends StatefulWidget {
  const PanoramaAction({super.key});

  @override
  State<PanoramaAction> createState() => _PanoramaActionState();
}

class _PanoramaActionState extends State<PanoramaAction> with SingleTickerProviderStateMixin, StreamDeckMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(seconds: 1))
    ..repeat();

  String _style = _defaultStyle;
  StreamSubscription<CommonReceivedEvent>? _sub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sub == null) {
      _sub = client.eventsFor().listen(_onEvent);
      client.getSettings();
    }
  }

  void _onEvent(CommonReceivedEvent event) {
    if (event case DidReceiveSettingsEvent(:final payload)) {
      final style = payload.settings['style'];
      if (style is String && kPanoramaStyles.containsKey(style) && style != _style) {
        setState(() => _style = style);
      }
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = StreamDeck.actionOf(context)!;
    final layout = StreamDeck.layoutOf(context);
    final isEncoder = action.payload.controller == ActionType.encoder;
    final tile = tileWorldRect(layout, isEncoder, action.payload.coordinates.column, action.payload.coordinates.row);
    final world = panoramaWorld(layout);
    final paint = kPanoramaStyles[_style] ?? kPanoramaStyles[_defaultStyle]!;

    return StreamDeckAction(
      builder: (context) => AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => CustomPaint(painter: paint(tile, world, _clock.elapsedMilliseconds.toDouble())),
      ),
    );
  }
}
