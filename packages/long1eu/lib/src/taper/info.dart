import 'dart:async';

import 'package:flutter/material.dart';
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:long1eu/src/taper/widgets/background.dart';
import 'package:long1eu/src/taper/widgets/gauge.dart';
import 'package:long1eu/src/taper/widgets/loading.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class TaperInfoAction extends StatefulWidget {
  const TaperInfoAction({super.key});

  @override
  State<TaperInfoAction> createState() => _TaperInfoActionState();
}

class _TaperInfoActionState extends State<TaperInfoAction>
    with StreamDeckMixin {
  Source _source = Source.diluted;
  StreamSubscription<CommonReceivedEvent>? _sub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sub == null) {
      _sub = client.eventsFor().listen(_onEvent);
      client.getSettings();
    }
  }

  void _onEvent(CommonReceivedEvent event) {
    if (event is DidReceiveSettingsEvent) {
      final raw = event.payload.settings['source'] as String?;
      if (raw != null) {
        final parsed = Source.values.where((s) => s.name == raw).firstOrNull;
        if (parsed != null && parsed != _source) {
          setState(() => _source = parsed);
        }
      }
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final status = TaperProvider.statusOf(context);
    final summary = switch (_source) {
      Source.diluted => status?.diluted,
      Source.stock => status?.stock,
      Source.solid => status?.solid,
    };

    final color = switch (_source) {
      Source.diluted => Colors.orangeAccent,
      Source.stock => Colors.greenAccent,
      Source.solid => Colors.blueAccent,
    };

    return StreamDeckAction(
      builder: (context) {
        if (summary == null) {
          return TaperBackground(
            glowColor: color,
            child: TapperLoadingIndicator(color: color),
          );
        }
        return TaperBackground(
          glowColor: color,
          child: Gauge(summary: summary, color: color),
        );
      },
    );
  }
}
