import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class HelloWorldAction extends StatefulWidget {
  const HelloWorldAction({super.key});

  @override
  State<HelloWorldAction> createState() => _HelloWorldActionState();
}

class _HelloWorldActionState extends State<HelloWorldAction> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      onKeyDown: () => setState(() => _count++),
      onDialRotate: (ticks) => setState(() => _count += ticks),
      onDialDown: () {
        setState(() => _count = 0);
      },
      onDialUp: () {
        final action = StreamDeck.actionOf(context)!;
        final client = StreamDeck.clientOf(context)!;
        client.setState(action.context, 0);
      },
      onTouchTap: (_) => setState(() => _count = 0),
      keypadChild: Container(
        color: Colors.black,
        child: Center(
          child: Column(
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
      ),
      encoderChild: Container(
        color: Colors.black,
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$_count',
                style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              const Text('taps', style: TextStyle(color: Colors.white54, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}
