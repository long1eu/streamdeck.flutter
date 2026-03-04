import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_remote_display/flutter_remote_display.dart';
import 'package:flutter_remote_display_example/actions.dart';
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

void main(List<String> args) {
  WidgetsFlutterBinding.ensureInitialized();
  initLogging();

  _log.info('SD plugin args (${args.length}): $args');

  if (args.isEmpty) {
    _log.severe('No args received, exiting.');
    exit(1);
  }

  late final StreamDeckController controller;
  try {
    controller = StreamDeckController.fromArgs(args);
  } on ArgumentError catch (e) {
    _log.severe('Failed to parse SD args: $e');
    exit(1);
  }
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
  // Encoder event subscriptions keyed by context ID.
  final _encoderSubs = <String, StreamSubscription<StreamDeckEvent>>{};

  // Tapper state
  int _counter = 0;
  final _encoderValues = <String, double>{};

  // Stopwatch state
  bool _swRunning = false;
  Duration _swElapsed = Duration.zero;
  Timer? _swTimer;

  // System monitor state
  double _cpuPercent = 0.0;
  double _memPercent = 0.0;
  Timer? _sysTimer;

  // Dice state
  int actionDiceFace = 1;
  final _random = Random();

  static const _defaultColors = [
    Color(0xFFE53935),
    Color(0xFF8E24AA),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFB8C00),
    Color(0xFF00ACC1),
    Color(0xFF7CB342),
    Color(0xFFD81B60),
  ];

  static const _iconMap = <String, IconData>{
    'add': Icons.add,
    'remove': Icons.remove,
    'refresh': Icons.refresh,
    'grid_view': Icons.grid_view,
    'devices': Icons.devices,
    'flutter_dash': Icons.flutter_dash,
    'wifi': Icons.wifi,
    'volume_up': Icons.volume_up,
    'brightness_6': Icons.brightness_6,
    'tune': Icons.tune,
    'mic': Icons.mic,
  };

  /// Resolve color from settings or derive a stable default from contextId.
  static Color _colorFor(ActionContext ac) {
    final hex = ac.payload.settings['color'] as String?;
    if (hex != null && hex.length == 6) {
      final value = int.tryParse(hex, radix: 16);
      if (value != null) return Color(0xFF000000 | value);
    }
    return _defaultColors[ac.context.hashCode.abs() % _defaultColors.length];
  }

  static IconData _iconFor(String? name, {IconData fallback = Icons.help}) {
    if (name == null) return fallback;
    return _iconMap[name] ?? fallback;
  }

  @override
  void dispose() {
    for (final sub in _encoderSubs.values) {
      sub.cancel();
    }
    _swTimer?.cancel();
    _sysTimer?.cancel();
    super.dispose();
  }

  // --- Tapper ---

  void _handleKeyTap(ActionContext ac) {
    final role = ac.payload.settings['role'] as String? ?? 'counter';
    switch (role) {
      case 'sub':
        setState(() => _counter--);
      case 'add':
        setState(() => _counter++);
      case 'reset':
        setState(() => _counter = 0);
    }
  }

  void _handleDialRotate(String contextId, int ticks) {
    setState(() {
      final current = _encoderValues[contextId] ?? 0.5;
      _encoderValues[contextId] = (current + ticks * 0.05).clamp(0.0, 1.0);
    });
  }

  Widget _buildTapper(BuildContext context, ActionContext ac) {
    if (ac.payload.type == ActionType.encoder) {
      return _buildTapperEncoder(context, ac);
    }
    return _buildTapperKey(context, ac);
  }

  Widget _buildTapperKey(BuildContext context, ActionContext ac) {
    final color = _colorFor(ac);
    final role = ac.payload.settings['role'] as String? ?? 'counter';
    final coords = ac.payload.coordinates;

    final Widget child;
    if (role == 'counter') {
      child = CounterDisplayKey(counter: _counter, color: color);
    } else {
      final label = ac.payload.settings['label'] as String? ?? role.toUpperCase();
      final icon = _iconFor(ac.payload.settings['icon'] as String?, fallback: Icons.touch_app);
      child = IconLabelKey(icon: icon, label: label, color: color);
    }

    return StreamDeckKey(
      key: ValueKey('key_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      row: coords.row,
      child: GestureDetector(
        onTap: () => _handleKeyTap(ac),
        child: Container(
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color, width: 2),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildTapperEncoder(BuildContext context, ActionContext ac) {
    final color = _colorFor(ac);
    final label = ac.payload.settings['label'] as String? ?? 'VOL';
    final icon = _iconFor(ac.payload.settings['icon'] as String?, fallback: Icons.volume_up);
    final value = _encoderValues[ac.context] ?? 0.5;
    final coords = ac.payload.coordinates;

    return StreamDeckDial(
      key: ValueKey('enc_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      onCreated: (ctrl) {
        _encoderSubs[ac.context]?.cancel();
        _encoderSubs[ac.context] = ctrl.events.listen((event) {
          if (event is DialRotateEvent) {
            _handleDialRotate(ac.context, event.ticks);
          }
        });
      },
      child: EncoderDial(label: label, icon: icon, color: color, value: value),
    );
  }

  // --- Clock ---

  Widget _buildClock(BuildContext context, ActionContext ac) {
    final coords = ac.payload.coordinates;
    return StreamDeckKey(
      key: ValueKey('key_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      row: coords.row,
      continuous: true,
      child: ClockKey(color: _colorFor(ac)),
    );
  }

  // --- Stopwatch ---

  void _swToggle() {
    setState(() {
      _swRunning = !_swRunning;
      if (_swRunning) {
        _swTimer = Timer.periodic(const Duration(milliseconds: 30), (_) {
          setState(() {
            _swElapsed += const Duration(milliseconds: 30);
          });
        });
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

  Widget _buildStopwatch(BuildContext context, ActionContext ac) {
    if (ac.payload.type == ActionType.encoder) {
      return _buildStopwatchEncoder(context, ac);
    }
    return _buildStopwatchKey(context, ac);
  }

  Widget _buildStopwatchKey(BuildContext context, ActionContext ac) {
    final coords = ac.payload.coordinates;
    return StreamDeckKey(
      key: ValueKey('key_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      row: coords.row,
      continuous: true,
      child: GestureDetector(
        onTap: _swToggle,
        child: StopwatchKey(elapsed: _swElapsed, running: _swRunning),
      ),
    );
  }

  Widget _buildStopwatchEncoder(BuildContext context, ActionContext ac) {
    final coords = ac.payload.coordinates;
    return StreamDeckDial(
      key: ValueKey('enc_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      continuous: true,
      onCreated: (ctrl) {
        _encoderSubs[ac.context]?.cancel();
        _encoderSubs[ac.context] = ctrl.events.listen((event) {
          switch (event) {
            case DialDownEvent():
              _swToggle();
            case DialRotateEvent(:final ticks):
              if (!_swRunning && ticks != 0) _swReset();
            case DialUpEvent():
            case TouchTapEvent():
            case KeyDownEvent():
            case KeyUpEvent():
              break;
          }
        });
      },
      child: StopwatchDial(elapsed: _swElapsed, running: _swRunning),
    );
  }

  // --- System Monitor ---

  Future<void> _sysRefresh() async {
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
      final ncpu = int.tryParse((results[1].stdout as String).trim()) ?? 1;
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
    final hasSystem = contexts.values.any((ac) => ac.action == actionSystem);
    if (hasSystem && _sysTimer == null) {
      _sysRefresh();
      _sysTimer = Timer.periodic(const Duration(seconds: 2), (_) => _sysRefresh());
    } else if (!hasSystem && _sysTimer != null) {
      _sysTimer!.cancel();
      _sysTimer = null;
    }
  }

  Widget _buildSystem(BuildContext context, ActionContext ac) {
    if (ac.payload.type == ActionType.encoder) {
      return _buildSystemEncoder(context, ac);
    }
    return _buildSystemKey(context, ac);
  }

  Widget _buildSystemKey(BuildContext context, ActionContext ac) {
    final color = _colorFor(ac);
    final metric = ac.payload.settings['metric'] ?? 'cpu';
    final value = metric == 'mem' ? _memPercent : _cpuPercent;
    final label = metric == 'mem' ? 'MEM' : 'CPU';
    final coords = ac.payload.coordinates;
    return StreamDeckKey(
      key: ValueKey('key_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      row: coords.row,
      continuous: true,
      child: GestureDetector(
        onTap: _sysRefresh,
        child: SystemKey(value: value, label: label, color: color),
      ),
    );
  }

  Widget _buildSystemEncoder(BuildContext context, ActionContext ac) {
    final coords = ac.payload.coordinates;
    return StreamDeckDial(
      key: ValueKey('enc_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      continuous: true,
      onCreated: (ctrl) {
        _encoderSubs[ac.context]?.cancel();
        _encoderSubs[ac.context] = ctrl.events.listen((event) {
          switch (event) {
            case TouchTapEvent():
            case DialRotateEvent():
              _sysRefresh();
            case DialDownEvent():
            case DialUpEvent():
            case KeyDownEvent():
            case KeyUpEvent():
              break;
          }
        });
      },
      child: SystemDial(cpuPercent: _cpuPercent, memPercent: _memPercent, color: _colorFor(ac)),
    );
  }

  // --- Dice ---

  void _rollDice() async {
    for (var i = 0; i < 5; i++) {
      setState(() => actionDiceFace = _random.nextInt(6) + 1);
      await Future<void>.delayed(const Duration(milliseconds: 60));
    }
  }

  Widget _buildDice(BuildContext context, ActionContext ac) {
    final coords = ac.payload.coordinates;
    return StreamDeckKey(
      key: ValueKey('key_${ac.context}'),
      contextId: ac.context,
      col: coords.column,
      row: coords.row,
      child: GestureDetector(
        onTap: _rollDice,
        child: DiceKey(face: actionDiceFace, color: _colorFor(ac)),
      ),
    );
  }

  // --- Build ---

  @override
  Widget build(BuildContext context) {
    final sdPlusId = StreamDeckLayout.sdPlusDeviceId(widget.controller.client.info);
    return StreamDeckApp(
      controller: widget.controller,
      deviceId: sdPlusId,
      builder: (context, contexts) {
        _updateTimers(contexts);
        return StreamDeckRouter(
          contexts: contexts,
          builders: {
            actionTapper: (context, ac, _) => _buildTapper(context, ac),
            actionClock: (context, ac, _) => _buildClock(context, ac),
            actionStopwatch: (context, ac, _) => _buildStopwatch(context, ac),
            actionSystem: (context, ac, _) => _buildSystem(context, ac),
            actionDice: (context, ac, _) => _buildDice(context, ac),
          },
        );
      },
    );
  }
}
