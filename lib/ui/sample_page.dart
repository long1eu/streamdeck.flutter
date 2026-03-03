import 'package:flutter/material.dart';
import 'package:flutter_remote_display/services/input_injection_service.dart';

class SamplePage extends StatefulWidget {
  const SamplePage({super.key, this.onKeyPressed});

  /// Called from the SD event stream with (col, row) on keyUp.
  final void Function(int col, int row)? onKeyPressed;

  @override
  State<SamplePage> createState() => SamplePageState();
}

class SamplePageState extends State<SamplePage> {
  int _counter = 0;
  final _encoderValues = [0.7, 0.5, 0.3, 0.9];

  void handleDialRotate(int col, int ticks) {
    if (col < 0 || col >= _encoderValues.length) return;
    setState(() {
      _encoderValues[col] =
          (_encoderValues[col] + ticks * 0.05).clamp(0.0, 1.0);
    });
  }

  void handleKeyPress(int col, int row) {
    final index = row * StreamDeckLayout.keyCols + col;
    switch (index) {
      case 1:
        setState(() => _counter--);
      case 2:
        setState(() => _counter++);
      case 3:
        setState(() => _counter = 0);
    }
  }

  static const _keyColors = [
    Color(0xFFE53935), // red
    Color(0xFF8E24AA), // purple
    Color(0xFF1E88E5), // blue
    Color(0xFF43A047), // green
    Color(0xFFFB8C00), // orange
    Color(0xFF00ACC1), // cyan
    Color(0xFF7CB342), // lime
    Color(0xFFD81B60), // pink
  ];

  @override
  Widget build(BuildContext context) {
    const cols = StreamDeckLayout.keyCols;
    const rows = StreamDeckLayout.keyRows;
    const size = StreamDeckLayout.keySize;
    const encW = StreamDeckLayout.encoderWidth;
    const encH = StreamDeckLayout.encoderHeight;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: cols * size,
            height: rows * size,
            child: Column(
              children: List.generate(rows, (row) {
                return Row(
                  children: List.generate(cols, (col) {
                    final index = row * cols + col;
                    return _buildKey(col, row, index);
                  }),
                );
              }),
            ),
          ),
          SizedBox(
            height: encH,
            child: Row(
              children: List.generate(4, (i) {
                return SizedBox(
                  width: encW,
                  height: encH,
                  child: _buildEncoder(i),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKey(int col, int row, int index) {
    const size = StreamDeckLayout.keySize;
    final color = _keyColors[index % _keyColors.length];

    return SizedBox(
      width: size,
      height: size,
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color, width: 2),
        ),
        child: _keyContent(index, color),
      ),
    );
  }

  Widget _keyContent(int index, Color color) {
    switch (index) {
      case 0:
        return _counterDisplay(color);
      case 1:
        return _iconLabel(Icons.remove, 'SUB', color);
      case 2:
        return _iconLabel(Icons.add, 'ADD', color);
      case 3:
        return _iconLabel(Icons.refresh, 'RESET', color);
      case 4:
        return _iconLabel(Icons.grid_view, 'GRID', color);
      case 5:
        return _iconLabel(Icons.devices, 'SD+', color);
      case 6:
        return _iconLabel(Icons.flutter_dash, 'Flutter', color);
      case 7:
        return _iconLabel(Icons.wifi, 'LIVE', color);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _counterDisplay(Color color) {
    return Center(
      child: Text(
        '$_counter',
        style: TextStyle(
          color: color,
          fontSize: 56,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static const _encoderConfigs = [
    (label: 'VOL', icon: Icons.volume_up, color: Color(0xFF1E88E5)),
    (label: 'BRT', icon: Icons.brightness_6, color: Color(0xFFFB8C00)),
    (label: 'BAL', icon: Icons.tune, color: Color(0xFF43A047)),
    (label: 'MIC', icon: Icons.mic, color: Color(0xFFE53935)),
  ];

  Widget _buildEncoder(int index) {
    final cfg = _encoderConfigs[index];
    final value = _encoderValues[index];
    return Container(
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: cfg.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: cfg.color.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          Icon(cfg.icon, size: 28, color: cfg.color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cfg.label,
                  style: TextStyle(
                    color: cfg.color,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                _encoderBar(cfg.color, value),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${(value * 100).toInt()}%',
            style: TextStyle(
              color: cfg.color.withValues(alpha: 0.8),
              fontSize: 12,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _encoderBar(Color color, double value) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 8,
        child: LinearProgressIndicator(
          value: value,
          backgroundColor: color.withValues(alpha: 0.15),
          valueColor: AlwaysStoppedAnimation(color),
        ),
      ),
    );
  }

  Widget _iconLabel(IconData icon, String label, Color color) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: color),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
