import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/src/models.dart';
import 'package:flutter_remote_display/src/stream_deck_handler.dart';

/// Routes active action contexts to per-action-UUID widget builders.
///
/// Each builder receives an [ActionContext] and must return the
/// appropriate widget — a [StreamDeckKey] for keypad actions or a
/// [StreamDeckDial] for encoder actions. Check `ac.payload.type`
/// to dispatch.
class StreamDeckRouter extends StatelessWidget {
  const StreamDeckRouter({super.key, required this.contexts, this.builders = const {}});

  final Map<String, ActionContext> contexts;
  final Map<String, ValueWidgetBuilder<ActionContext>> builders;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final ac in contexts.values) //
          builders[ac.action]?.call(context, ac, null) ?? SizedBox(child: Text('No builder for action: ${ac.action}')),
      ],
    );
  }
}
