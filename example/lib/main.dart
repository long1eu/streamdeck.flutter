import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_remote_display/flutter_remote_display.dart';
import 'package:flutter_remote_display_example/logger.dart';
import 'package:flutter_remote_display_example/widgets/clock_key.dart';
import 'package:flutter_remote_display_example/widgets/counter_display_key.dart';
import 'package:flutter_remote_display_example/widgets/dice_key.dart';
import 'package:flutter_remote_display_example/widgets/encoder_dial.dart';
import 'package:flutter_remote_display_example/widgets/icon_label_key.dart';
import 'package:flutter_remote_display_example/widgets/stopwatch_dial.dart';
import 'package:flutter_remote_display_example/widgets/stopwatch_key.dart';
import 'package:flutter_remote_display_example/widgets/system_dial.dart';
import 'package:flutter_remote_display_example/widgets/system_key.dart';
import 'package:logging/logging.dart';

final _log = Logger('main');

const _tapper = 'eu.long1.flutter.tapper';
const _clock = 'eu.long1.flutter.clock';
const _stopwatch = 'eu.long1.flutter.stopwatch';
const _system = 'eu.long1.flutter.system';
const _dice = 'eu.long1.flutter.dice';

void main(List<String> args) {
  WidgetsFlutterBinding.ensureInitialized();
  initLogging();

  _log.info('SD plugin args (${args.length}): $args');

  if (args.isEmpty) {
    _log.severe('No args received, exiting.');
    exit(1);
  }

  late final StreamDeckClient client;
  try {
    client = StreamDeckClient.fromArgs(args);
  } on ArgumentError catch (e) {
    _log.severe('Failed to parse SD args: $e');
    exit(1);
  }

  final capture = FrameCaptureService();
  final controller = StreamDeckController(
    client: client,
    capture: capture,
  );
  controller.connect();

  _log.info('Starting StreamDeckApp');
  runApp(_ExampleApp(controller: controller));
}

class _ExampleApp extends StatefulWidget {
  const _ExampleApp({required this.controller});

  final StreamDeckController controller;

  @override
  State<_ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<_ExampleApp> {
  // Tapper state
  int _counter = 0;
  final _encoderValues = <int, double>{};

  // Stopwatch state
  bool _swRunning = false;
  Duration _swElapsed = Duration.zero;
  Timer? _swTimer;

  // System monitor state
  double _cpuPercent = 0.0;
  double _memPercent = 0.0;
  Timer? _sysTimer;

  // Dice state
  int _diceFace = 1;
  final _random = Random();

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
    (icon: null, label: null),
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

  @override
  void dispose() {
    _swTimer?.cancel();
    _sysTimer?.cancel();
    super.dispose();
  }

  // --- Tapper ---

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
      _encoderValues[col] = (current + ticks * 0.05).clamp(0.0, 1.0);
    });
  }

  Widget _buildTapperKey(BuildContext context, ActionContext ac) {
    final index = ac.row * 4 + ac.column;
    final color = _keyColors[index % _keyColors.length];
    final cfg = _keyConfigs[index % _keyConfigs.length];

    final Widget child;
    if (cfg.icon == null) {
      child = CounterDisplayKey(counter: _counter, color: color);
    } else {
      child = IconLabelKey(icon: cfg.icon!, label: cfg.label!, color: color);
    }

    return GestureDetector(
      onTap: () => _handleKeyTap(ac.column, ac.row),
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color, width: 2),
        ),
        child: child,
      ),
    );
  }

  Widget _buildTapperEncoder(BuildContext context, ActionContext ac) {
    final cfg = _encoderConfigs[ac.column % _encoderConfigs.length];
    final value = _encoderValues[ac.column] ?? 0.5;
    return StreamDeckDial(
      key: ValueKey('enc_${ac.contextId}'),
      contextId: ac.contextId,
      col: ac.column,
      onDialRotate: (ticks) => _handleDialRotate(ac.column, ticks),
      child: EncoderDial(
        label: cfg.label,
        icon: cfg.icon,
        color: cfg.color,
        value: value,
      ),
    );
  }

  // --- Clock ---

  Widget _buildClockKey(BuildContext context, ActionContext ac) {
    final index = ac.row * 4 + ac.column;
    final color = _keyColors[index % _keyColors.length];
    return ClockKey(color: color);
  }

  // --- Stopwatch ---

  void _swToggle() {
    setState(() {
      _swRunning = !_swRunning;
      if (_swRunning) {
        _swTimer = Timer.periodic(
          const Duration(milliseconds: 30),
          (_) {
            setState(() {
              _swElapsed += const Duration(milliseconds: 30);
            });
          },
        );
      } else {
        _swTimer?.cancel();
        _swTimer = null;
      }
    });
  }

  void _swReset() {
    if (_swRunning) return;
    setState(() => _swElapsed = Duration.zero);
  }

  Widget _buildStopwatchKey(BuildContext context, ActionContext ac) {
    return GestureDetector(
      onTap: _swToggle,
      child: StopwatchKey(elapsed: _swElapsed, running: _swRunning),
    );
  }

  Widget _buildStopwatchEncoder(BuildContext context, ActionContext ac) {
    return StreamDeckDial(
      key: ValueKey('sw_enc_${ac.contextId}'),
      contextId: ac.contextId,
      col: ac.column,
      continuous: true,
      onDialDown: _swToggle,
      onDialRotate: (ticks) {
        if (!_swRunning && ticks != 0) _swReset();
      },
      child: StopwatchDial(elapsed: _swElapsed, running: _swRunning),
    );
  }

  // --- System Monitor ---

  void _sysRefresh() async {
    try {
      final results = await Future.wait([
        Process.run('sysctl', ['-n', 'vm.loadavg']),
        Process.run('sysctl', ['-n', 'hw.ncpu']),
        Process.run('vm_stat', []),
      ]);

      // CPU: load average / ncpu → percentage
      final loadStr = (results[0].stdout as String).trim();
      final loadMatch = RegExp(r'[\d.]+').firstMatch(loadStr);
      final load = double.tryParse(loadMatch?.group(0) ?? '') ?? 0;
      final ncpu = int.tryParse(
            (results[1].stdout as String).trim(),
          ) ??
          1;
      final cpu = (load / ncpu).clamp(0.0, 1.0);

      // Memory: vm_stat pages → used/total ratio
      final vmLines = (results[2].stdout as String).split('\n');
      int pages(String label) {
        for (final line in vmLines) {
          if (line.contains(label)) {
            final m = RegExp(r'(\d+)').firstMatch(line);
            return int.tryParse(m?.group(1) ?? '') ?? 0;
          }
        }
        return 0;
      }

      final free = pages('Pages free');
      final active = pages('Pages active');
      final wired = pages('Pages wired');
      final total = free + active + wired;
      final mem = total > 0 ? ((active + wired) / total) : 0.0;

      if (!mounted) return;
      setState(() {
        _cpuPercent = cpu;
        _memPercent = mem.clamp(0.0, 1.0);
      });
    } on ProcessException {
      // Silently ignore on platforms where commands are unavailable.
    }
  }

  void _updateTimers(Map<String, ActionContext> contexts) {
    final hasSystem = contexts.values.any((ac) => ac.action == _system);
    if (hasSystem && _sysTimer == null) {
      _sysRefresh();
      _sysTimer = Timer.periodic(
        const Duration(seconds: 2),
        (_) => _sysRefresh(),
      );
    } else if (!hasSystem && _sysTimer != null) {
      _sysTimer!.cancel();
      _sysTimer = null;
    }
  }

  Widget _buildSystemKey(BuildContext context, ActionContext ac) {
    final index = ac.row * 4 + ac.column;
    final color = _keyColors[index % _keyColors.length];
    return GestureDetector(
      onTap: _sysRefresh,
      child: SystemKey(value: _cpuPercent, label: 'CPU', color: color),
    );
  }

  Widget _buildSystemEncoder(BuildContext context, ActionContext ac) {
    return StreamDeckDial(
      key: ValueKey('sys_enc_${ac.contextId}'),
      contextId: ac.contextId,
      col: ac.column,
      continuous: true,
      onTouchTap: (_) => _sysRefresh(),
      onDialRotate: (_) => _sysRefresh(),
      child: SystemDial(
        cpuPercent: _cpuPercent,
        memPercent: _memPercent,
        color: const Color(0xFF1E88E5),
      ),
    );
  }

  // --- Dice ---

  void _rollDice() async {
    for (var i = 0; i < 5; i++) {
      setState(() => _diceFace = _random.nextInt(6) + 1);
      await Future<void>.delayed(const Duration(milliseconds: 60));
    }
  }

  Widget _buildDiceKey(BuildContext context, ActionContext ac) {
    final index = ac.row * 4 + ac.column;
    final color = _keyColors[index % _keyColors.length];
    return GestureDetector(
      onTap: _rollDice,
      child: DiceKey(face: _diceFace, color: color),
    );
  }

  // --- Build ---

  @override
  Widget build(BuildContext context) {
    return StreamDeckApp(
      controller: widget.controller,
      builder: (context, contexts) {
        _updateTimers(contexts);
        return StreamDeckRouter(
          contexts: contexts,
          keyBuilders: {
            _tapper: _buildTapperKey,
            _clock: _buildClockKey,
            _stopwatch: _buildStopwatchKey,
            _system: _buildSystemKey,
            _dice: _buildDiceKey,
          },
          encoderBuilders: {
            _tapper: _buildTapperEncoder,
            _stopwatch: _buildStopwatchEncoder,
            _system: _buildSystemEncoder,
          },
          continuousKeys: const {_clock, _stopwatch, _system},
        );
      },
    );
  }
}
