import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/src/stream_deck_client.dart';
import 'package:flutter_remote_display/src/stream_deck_handler.dart';

/// Builds a widget for a single key slot.
typedef KeyBuilder = Widget Function(BuildContext context, ActionContext ac);

/// Builds a widget for a single encoder/dial slot.
///
/// Should return a [StreamDeckDial] widget with the appropriate
/// callbacks (onDialRotate, onTouchTap, etc.) and child.
typedef EncoderBuilder = Widget Function(BuildContext context, ActionContext ac);

/// Routes active action contexts to per-action-UUID widget builders.
///
/// For keys: wraps the builder result in [StreamDeckKey] (handles
/// pointer injection and positioning automatically).
///
/// For encoders: the builder must return a complete [StreamDeckDial]
/// widget (with callbacks), since dial events require per-action
/// callback wiring that the router cannot provide.
class StreamDeckRouter extends StatelessWidget {
  const StreamDeckRouter({
    super.key,
    required this.contexts,
    this.keyBuilders = const {},
    this.encoderBuilders = const {},
    this.continuousKeys = const {},
  });

  final Map<String, ActionContext> contexts;
  final Map<String, KeyBuilder> keyBuilders;
  final Map<String, EncoderBuilder> encoderBuilders;
  final Set<String> continuousKeys;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final ac in contexts.values)
          if (ac.isKeypad) _buildKey(context, ac) else if (ac.isEncoder) _buildEncoder(context, ac),
      ],
    );
  }

  Widget _buildKey(BuildContext context, ActionContext ac) {
    final builder = keyBuilders[ac.action];
    if (builder == null) return const SizedBox.shrink();
    return StreamDeckKey(
      key: ValueKey('key_${ac.contextId}'),
      contextId: ac.contextId,
      col: ac.column,
      row: ac.row,
      continuous: continuousKeys.contains(ac.action),
      child: builder(context, ac),
    );
  }

  Widget _buildEncoder(BuildContext context, ActionContext ac) {
    final builder = encoderBuilders[ac.action];
    if (builder == null) return const SizedBox.shrink();
    return builder(context, ac);
  }
}
