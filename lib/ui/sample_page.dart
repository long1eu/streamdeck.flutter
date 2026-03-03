import 'package:flutter/material.dart';
import 'package:flutter_remote_display/services/stream_deck_client.dart';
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
  final _encoderValues = <int, double>{};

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

  void _handleKeyTap(int col, int row) {
    final index = row * 4 + col;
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
    setState(() {
      final current = _encoderValues[col] ?? 0.5;
      _encoderValues[col] =
          (current + ticks * 0.05).clamp(0.0, 1.0);
    });
  }

  Widget _buildKeyChild(int index, Color color) {
    final cfg = _keyConfigs[index % _keyConfigs.length];
    if (cfg.icon == null) {
      return CounterDisplayKey(
        counter: _counter,
        color: color,
      );
    }
    return IconLabelKey(
      icon: cfg.icon!,
      label: cfg.label!,
      color: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    final client = StreamDeckScope.of(context).client;

    return Scaffold(
      backgroundColor: Colors.black,
      body: ListenableBuilder(
        listenable: client,
        builder: (context, _) {
          final contexts = client.activeContexts;
          return Stack(
            children: [
              for (final ac in contexts.values)
                if (ac.isKeypad) _buildKey(ac),
              for (final ac in contexts.values)
                if (ac.isEncoder) _buildDial(ac),
            ],
          );
        },
      ),
    );
  }

  Widget _buildKey(ActionContext ac) {
    final index = ac.row * 4 + ac.column;
    final color = _keyColors[index % _keyColors.length];
    return StreamDeckKey(
      key: ValueKey('key_${ac.column}_${ac.row}'),
      col: ac.column,
      row: ac.row,
      child: GestureDetector(
        onTap: () => _handleKeyTap(ac.column, ac.row),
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
  }

  Widget _buildDial(ActionContext ac) {
    final cfg = _encoderConfigs[
        ac.column % _encoderConfigs.length];
    final value = _encoderValues[ac.column] ?? 0.5;
    return StreamDeckDial(
      key: ValueKey('enc_${ac.column}'),
      col: ac.column,
      onDialRotate: (ticks) =>
          _handleDialRotate(ac.column, ticks),
      child: EncoderDial(
        label: cfg.label,
        icon: cfg.icon,
        color: cfg.color,
        value: value,
      ),
    );
  }
}
