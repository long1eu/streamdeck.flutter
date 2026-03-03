import 'package:flutter/material.dart';
import 'package:flutter_remote_display/services/stream_deck_layout.dart';
import 'package:flutter_remote_display/services/stream_deck_handler.dart';
import 'package:flutter_remote_display/ui/dials/encoder_dial.dart';
import 'package:flutter_remote_display/ui/keys/counter_display_key.dart';
import 'package:flutter_remote_display/ui/keys/icon_label_key.dart';

class SamplePage extends StatefulWidget {
  const SamplePage({super.key});

  @override
  State<SamplePage> createState() => _SamplePageState();
}

class _SamplePageState extends State<SamplePage> {
  int _counter = 0;
  final _encoderValues = [0.7, 0.5, 0.3, 0.9];

  static const _keyColors = [
    Color(0xFFE53935),
    Color(0xFF8E24AA),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFB8C00),
    Color(0xFF00ACC1),
    Color(0xFF7CB342),
    Color(0xFFD81B60),
  ];

  static const _keyConfigs = [
    (icon: null, label: null), // counter display
    (icon: Icons.remove, label: 'SUB'),
    (icon: Icons.add, label: 'ADD'),
    (icon: Icons.refresh, label: 'RESET'),
    (icon: Icons.grid_view, label: 'GRID'),
    (icon: Icons.devices, label: 'SD+'),
    (icon: Icons.flutter_dash, label: 'Flutter'),
    (icon: Icons.wifi, label: 'LIVE'),
  ];

  static const _encoderConfigs = [
    (label: 'VOL', icon: Icons.volume_up, color: Color(0xFF1E88E5)),
    (label: 'BRT', icon: Icons.brightness_6, color: Color(0xFFFB8C00)),
    (label: 'BAL', icon: Icons.tune, color: Color(0xFF43A047)),
    (label: 'MIC', icon: Icons.mic, color: Color(0xFFE53935)),
  ];

  void _handleKeyTap(int index) {
    switch (index) {
      case 1:
        setState(() => _counter--);
      case 2:
        setState(() => _counter++);
      case 3:
        setState(() => _counter = 0);
    }
  }

  void _handleDialRotate(int col, int ticks) {
    if (col < 0 || col >= _encoderValues.length) return;
    setState(() {
      _encoderValues[col] = (_encoderValues[col] + ticks * 0.05).clamp(0.0, 1.0);
    });
  }

  Widget _buildKeyChild(int index, Color color) {
    final cfg = _keyConfigs[index];
    if (cfg.icon == null) {
      return CounterDisplayKey(counter: _counter, color: color);
    }
    return IconLabelKey(icon: cfg.icon!, label: cfg.label!, color: color);
  }

  @override
  Widget build(BuildContext context) {
    const cols = StreamDeckLayout.keyCols;
    const rows = StreamDeckLayout.keyRows;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          for (int row = 0; row < rows; row++)
            for (int col = 0; col < cols; col++)
              Builder(
                builder: (context) {
                  final index = row * cols + col;
                  final color = _keyColors[index % _keyColors.length];
                  return StreamDeckKey(
                    col: col,
                    row: row,
                    child: GestureDetector(
                      onTap: () => _handleKeyTap(index),
                      child: Container(
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: color, width: 2),
                        ),
                        child: _buildKeyChild(index, color),
                      ),
                    ),
                  );
                },
              ),
          for (int i = 0; i < cols; i++)
            Builder(
              builder: (context) {
                final cfg = _encoderConfigs[i];
                return StreamDeckDial(
                  col: i,
                  onDialRotate: (ticks) => _handleDialRotate(i, ticks),
                  child: EncoderDial(label: cfg.label, icon: cfg.icon, color: cfg.color, value: _encoderValues[i]),
                );
              },
            ),
        ],
      ),
    );
  }
}
