import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_simulator/src/simulator.dart';
import 'package:streamdeck_simulator/src/slot.dart';

const _keySize = 120.0;
const _stripWidth = 200.0;
const _stripHeight = 100.0;
const _gap = 16.0;
const _scrollPerTick = 20.0;

/// The simulated Stream Deck +, with the plugin's status and log.
class DeckView extends StatelessWidget {
  const DeckView({super.key, required this.simulator});

  final Simulator simulator;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: simulator,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFF16181C),
          body: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(child: _Deck(simulator: simulator)),
                ),
              ),
              SizedBox(width: 340, child: _LogPanel(simulator: simulator)),
            ],
          ),
        );
      },
    );
  }
}

class _Deck extends StatelessWidget {
  const _Deck({required this.simulator});

  final Simulator simulator;

  @override
  Widget build(BuildContext context) {
    final keys = simulator.slots.where((slot) => !slot.isEncoder).toList();
    final encoders = simulator.slots.where((slot) => slot.isEncoder).toList();
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(color: const Color(0xFF08090B), borderRadius: BorderRadius.circular(24)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in [keys.sublist(0, 4), keys.sublist(4)])
            Padding(
              padding: const EdgeInsets.only(bottom: _gap),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final slot in row)
                    SizedBox(
                      width: _stripWidth,
                      child: Center(
                        child: _KeyTile(simulator: simulator, slot: slot),
                      ),
                    ),
                ],
              ),
            ),
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [for (final slot in encoders) _Encoder(simulator: simulator, slot: slot)],
          ),
        ],
      ),
    );
  }
}

class _KeyTile extends StatelessWidget {
  const _KeyTile({required this.simulator, required this.slot});

  final Simulator simulator;
  final Slot slot;

  @override
  Widget build(BuildContext context) {
    return _SlotMenu(
      simulator: simulator,
      slot: slot,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: slot.isPlaced ? (_) => simulator.keyDown(slot) : null,
        onTapUp: slot.isPlaced ? (_) => simulator.keyUp(slot) : null,
        onTapCancel: slot.isPlaced ? () => simulator.keyUp(slot) : null,
        child: _Display(slot: slot, simulator: simulator, width: _keySize, height: _keySize, radius: 16),
      ),
    );
  }
}

class _Encoder extends StatelessWidget {
  const _Encoder({required this.simulator, required this.slot});

  final Simulator simulator;
  final Slot slot;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _stripWidth,
      child: Column(
        children: [
          _SlotMenu(
            simulator: simulator,
            slot: slot,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: slot.isPlaced
                  ? (details) =>
                        simulator.touchTap(slot, details.localPosition.dx.round(), details.localPosition.dy.round())
                  : null,
              onLongPressStart: slot.isPlaced
                  ? (details) => simulator.touchTap(
                      slot,
                      details.localPosition.dx.round(),
                      details.localPosition.dy.round(),
                      hold: true,
                    )
                  : null,
              child: _Display(slot: slot, simulator: simulator, width: _stripWidth, height: _stripHeight, radius: 0),
            ),
          ),
          const SizedBox(height: 16),
          _Dial(simulator: simulator, slot: slot),
          const SizedBox(height: 8),
          _TriggerLabels(slot: slot),
        ],
      ),
    );
  }
}

/// Scroll over it or use the arrows to rotate. Click the middle to press.
class _Dial extends StatefulWidget {
  const _Dial({required this.simulator, required this.slot});

  final Simulator simulator;
  final Slot slot;

  @override
  State<_Dial> createState() => _DialState();
}

class _DialState extends State<_Dial> {
  double _scrolled = 0;
  bool _pressed = false;

  void _rotate(int ticks) => widget.simulator.dialRotate(widget.slot, ticks, pressed: _pressed);

  void _onScroll(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    _scrolled += event.scrollDelta.dy;
    final ticks = _scrolled ~/ _scrollPerTick;
    if (ticks == 0) return;
    _scrolled -= ticks * _scrollPerTick;
    _rotate(ticks);
  }

  void _setPressed(bool pressed) {
    setState(() => _pressed = pressed);
    if (pressed) {
      widget.simulator.dialDown(widget.slot);
    } else {
      widget.simulator.dialUp(widget.slot);
    }
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.slot.isPlaced;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Rotate left',
          color: Colors.white70,
          onPressed: enabled ? () => _rotate(-1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Listener(
          onPointerSignal: enabled ? _onScroll : null,
          child: GestureDetector(
            onTapDown: enabled ? (_) => _setPressed(true) : null,
            onTapUp: enabled ? (_) => _setPressed(false) : null,
            onTapCancel: enabled ? () => _setPressed(false) : null,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _pressed ? const Color(0xFF4A4F57) : const Color(0xFF2A2D33),
                border: Border.all(color: Colors.white24, width: 2),
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Rotate right',
          color: Colors.white70,
          onPressed: enabled ? () => _rotate(1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

class _TriggerLabels extends StatelessWidget {
  const _TriggerLabels({required this.slot});

  final Slot slot;

  @override
  Widget build(BuildContext context) {
    final labels = slot.triggerDescription.entries.map((entry) => '${entry.key}: ${entry.value}').join('\n');
    return Text(
      labels,
      textAlign: TextAlign.center,
      style: const TextStyle(color: Colors.white38, fontSize: 10),
    );
  }
}

/// Opens the place/remove menu: click an empty slot, or right-click a placed one.
class _SlotMenu extends StatelessWidget {
  const _SlotMenu({required this.simulator, required this.slot, required this.child});

  final Simulator simulator;
  final Slot slot;
  final Widget child;

  Future<void> _open(BuildContext context, Offset position) async {
    final options = simulator.actions.where((action) => action.fits(slot.controller)).toList();
    final selected = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(position.dx, position.dy, position.dx, position.dy),
      items: [
        for (final action in options) PopupMenuItem(value: action.uuid, child: Text(action.name)),
        if (options.isEmpty) const PopupMenuItem(enabled: false, child: Text('No actions fit this control')),
        if (slot.isPlaced) const PopupMenuItem(value: _removeValue, child: Text('Remove')),
      ],
    );
    if (selected == null) return;
    if (selected == _removeValue) {
      simulator.remove(slot);
    } else {
      simulator.place(slot, selected);
    }
  }

  static const _removeValue = '__remove__';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onSecondaryTapUp: slot.isPlaced ? (details) => _open(context, details.globalPosition) : null,
      onTapUp: slot.isPlaced ? null : (details) => _open(context, details.globalPosition),
      child: child,
    );
  }
}

class _Display extends StatelessWidget {
  const _Display({
    required this.slot,
    required this.simulator,
    required this.width,
    required this.height,
    required this.radius,
  });

  final Slot slot;
  final Simulator simulator;
  final double width;
  final double height;
  final double radius;

  String get _placeholder {
    if (!slot.isPlaced) return '+';
    final action = simulator.actions.where((candidate) => candidate.uuid == slot.action).firstOrNull;
    return slot.title ?? action?.name ?? slot.action ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final image = slot.image;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: width,
        height: height,
        color: slot.isPlaced ? const Color(0xFF1B1D21) : const Color(0xFF111215),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (image != null)
              Image.memory(image, gaplessPlayback: true, fit: BoxFit.fill, filterQuality: FilterQuality.medium)
            else
              Center(
                child: Text(
                  _placeholder,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ),
            if (slot.flash != null)
              ColoredBox(
                color: Colors.black54,
                child: Icon(
                  slot.flash == 'ok' ? Icons.check_circle : Icons.warning_amber_rounded,
                  size: 42,
                  color: slot.flash == 'ok' ? Colors.greenAccent : Colors.amberAccent,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LogPanel extends StatelessWidget {
  const _LogPanel({required this.simulator});

  final Simulator simulator;

  @override
  Widget build(BuildContext context) {
    final lines = simulator.log.reversed.toList();
    return ColoredBox(
      color: const Color(0xFF0E0F12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${simulator.bundle.name}\n${simulator.status.name}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ),
                TextButton(onPressed: simulator.restartPlugin, child: const Text('Restart')),
              ],
            ),
          ),
          if (simulator.warnings.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(
                '${simulator.warnings.length} protocol warning(s)',
                style: const TextStyle(color: Colors.amberAccent, fontSize: 12),
              ),
            ),
          const Divider(height: 1, color: Colors.white12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: lines.length,
              itemBuilder: (context, index) {
                final line = lines[index];
                return SelectableText(
                  line,
                  style: TextStyle(
                    color: line.startsWith('WARNING') ? Colors.amberAccent : Colors.white54,
                    fontSize: 11,
                    fontFamily: 'Menlo',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
