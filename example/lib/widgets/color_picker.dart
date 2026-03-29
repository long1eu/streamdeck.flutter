import 'dart:io';

import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

final _log = Logger('ColorPicker');

class ColorPickerAction extends StatefulWidget {
  const ColorPickerAction({super.key, required this.action});

  final ActionInfo action;

  @override
  State<ColorPickerAction> createState() => _ColorPickerActionState();
}

class _ColorPickerActionState extends State<ColorPickerAction> {
  StreamDeckActionController? _controller;
  double _hue = 0;
  double _saturation = 1.0;
  bool _locked = false;

  @override
  void initState() {
    super.initState();
    _hue = widget.action.setting('hue', 0)!;
    _saturation = widget.action.setting('saturation', 1.0)!;
    _locked = widget.action.setting('locked', false)!;
  }

  void _onDialRotate(int ticks) {
    if (_locked) return;
    setState(() {
      _hue = (_hue + ticks * 5) % 360;
    });
    _log.info('Dial rotate: hue=$_hue hex=$_hex');
    _save();
  }

  void _onDialDown() {
    _copyToClipboard();
  }

  void _onKeyDown() {
    _copyToClipboard();
  }

  void _onTouchTap(Offset position) {
    _copyToClipboard();
  }

  Future<void> _copyToClipboard() async {
    _log.info('Copying $_hex to clipboard');
    final p = await Process.start('pbcopy', []);
    p.stdin.write(_hex);
    await p.stdin.close();
    await p.exitCode;
  }

  void _save() {
    _controller?.setSettings({'hue': _hue, 'saturation': _saturation, 'locked': _locked});
  }

  Color get _color => HSVColor.fromAHSV(1, _hue, _saturation, 1).toColor();

  String get _hex => '#${_color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      onCreated: (c) => _controller = c,
      onKeyDown: _onKeyDown,
      onDialRotate: _onDialRotate,
      onDialDown: _onDialDown,
      onTouchTap: _onTouchTap,
      keypadChild: Container(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: _color,
                  shape: BoxShape.circle,
                  border: _locked ? Border.all(color: Colors.white, width: 3) : null,
                  boxShadow: [BoxShadow(color: _color.withValues(alpha: 0.5), blurRadius: 16)],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _hex,
                style: const TextStyle(color: Colors.white70, fontSize: 10, fontFamily: 'Courier'),
              ),
              if (_locked) const Icon(Icons.lock, color: Colors.white54, size: 10),
            ],
          ),
        ),
      ),
      encoderChild: Container(
        color: _color,
        padding: const EdgeInsetsDirectional.only(start: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _hex,
              style: TextStyle(
                color: _color.computeLuminance() > 0.5
                    ? Colors.black
                    : Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Courier',
              ),
            ),
            const SizedBox(height: 4),
            Container(
              height: 20,
              decoration: BoxDecoration(
                border: Border.all(
                  color: _color.computeLuminance() > 0.5
                      ? Colors.black
                      : Colors.white,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2.5),
                child: CustomPaint(
                  size: const Size(double.infinity, 17),
                  painter: _HueBarPainter(
                    hue: _hue,
                    locked: _locked,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HueBarPainter extends CustomPainter {
  _HueBarPainter({required this.hue, required this.locked});

  final double hue;
  final bool locked;

  @override
  void paint(Canvas canvas, Size size) {
    final barRect = Rect.fromLTWH(4, 2, size.width - 8, size.height - 4);

    // Draw hue gradient bar.
    for (var x = barRect.left; x < barRect.right; x++) {
      final h = ((x - barRect.left) / barRect.width) * 360;
      final paint = Paint()..color = HSVColor.fromAHSV(1, h, 1, 1).toColor();
      canvas.drawLine(Offset(x, barRect.top), Offset(x, barRect.bottom), paint);
    }

    // Draw indicator.
    final indicatorX = barRect.left + (hue / 360) * barRect.width;
    final indicatorPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(indicatorX, size.height / 2),
          width: 6,
          height: barRect.height + 4,
        ),
        const Radius.circular(2),
      ),
      indicatorPaint,
    );
  }

  @override
  bool shouldRepaint(_HueBarPainter old) => hue != old.hue || locked != old.locked;
}
