import 'dart:async';

import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class CounterAction extends StatefulWidget {
  const CounterAction({super.key});

  @override
  State<CounterAction> createState() => _CounterActionState();
}

class _CounterActionState extends State<CounterAction> with StreamDeckMixin {
  int _count = 0;
  int _state = 0;
  bool _initialized = false;
  StreamSubscription<CommonReceivedEvent>? _sub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _state = action?.payload.state ?? 0;
      _setup();
      _sub = client.eventsFor().listen(_onEvent);
    }
  }

  Future<void> _setup() async {
    final response = await client.getSettings();
    if (mounted) {
      setState(() => _count = response.payload.settings['count'] as int? ?? 0);
    }
  }

  void _onEvent(CommonReceivedEvent event) {
    if (!mounted) return;
    switch (event) {
      case KeyDownEvent():
        _save(_count + 1);
        _cycleState();
      case DialRotateEvent(:final payload):
        _save(_count + payload.ticks);
      case DialDownEvent():
        _save(0);
      case TouchTapEvent():
        _cycleState();
      default:
        break;
    }
  }

  void _cycleState() {
    final next = (_state + 1) % 2;
    setState(() => _state = next);
    client.setState(state: next);
  }

  void _save(int count) {
    setState(() => _count = count);
    client.setSettings(settings: {'count': count});
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;
    final color = _state == 0 ? theme.primaryColor : theme.colorScheme.secondary;

    return StreamDeckAction(
      builder: (context) {
        if (action == null) {
          return Container(
            color: Colors.red,
            child: const Center(child: Text('No action')),
          );
        } else if (action!.payload.controller == .keypad) {
          return Container(
            color: theme.scaffoldBackgroundColor,
            child: Center(
              child: Text(
                '$_count',
                style: countStyle?.copyWith(color: color, fontSize: 34),
              ),
            ),
          );
        } else {
          return Container(
            color: theme.scaffoldBackgroundColor,
            child: Center(
              child: Text(
                '$_count',
                style: countStyle?.copyWith(color: color, fontSize: 34),
              ),
            ),
          );
        }
      },
    );
  }
}
