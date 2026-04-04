import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class HelloWorldAction extends StatefulWidget {
  const HelloWorldAction({super.key});

  @override
  State<HelloWorldAction> createState() => _HelloWorldActionState();
}

class _HelloWorldActionState extends State<HelloWorldAction> with StreamDeckMixin {
  int _count = 0;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      final action = StreamDeck.actionOf(context)!;
      _count = action.payload.setting('count', 0)!.toInt();
    }
  }

  void _save() {
    client.setSettings(settings: {'count': _count});
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      onKeyDown: () {
        setState(() => _count++);
        _save();
      },
      onDialRotate: (ticks) {
        setState(() => _count += ticks);
        _save();
      },
      onDialDown: () {
        setState(() => _count = 0);
        _save();
      },
      onTouchTap: (_) {
        setState(() => _count = 0);
        _save();
      },
      builder: (context) {
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == ActionType.encoder;
        return Container(
          color: Colors.black,
          child: Center(
            child: isEncoder
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$_count',
                        style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      const Text('taps', style: TextStyle(color: Colors.white54, fontSize: 14)),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$_count',
                        style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text('taps', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
