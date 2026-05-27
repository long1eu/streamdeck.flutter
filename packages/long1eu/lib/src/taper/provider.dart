import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:long1eu/src/taper/data/api.dart';
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:rxdart/rxdart.dart';

final _log = Logger('TaperProvider');

class TaperProvider extends StatefulWidget {
  const TaperProvider({super.key, required this.child});

  final Widget child;

  static Status? statusOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_TaperInherited>()
        ?.status;
  }

  static TaperApi apiOf(BuildContext context) {
    return context.findAncestorStateOfType<_TaperProviderState>()!._api;
  }

  static Future<void> logDose(BuildContext context, LogRequest request) async {
    final state = context.findAncestorStateOfType<_TaperProviderState>();
    await state?.log(request);
  }

  @override
  State<TaperProvider> createState() => _TaperProviderState();
}

class _TaperProviderState extends State<TaperProvider> {
  final CompositeSubscription _sub = CompositeSubscription();
  final _api = TaperApi();
  Status? status;

  @override
  void initState() {
    super.initState();
    getStatus();

    Stream.periodic(const Duration(seconds: 10)) //
        .startWith(null)
        .takeWhile((_) => mounted)
        .listen((_) => getStatus())
        .addTo(_sub);
  }

  Future<void> getStatus() async {
    try {
      final status = await _api.getStatus();
      if (mounted) {
        final changed =
            this.status?.copyWith(timestamp: status.timestamp) != status;
        if (changed) {
          _log.info('Status changed: ${jsonEncode(status.toJson())}');
          setState(() => this.status = status);
        }
      }
    } on Exception catch (e) {
      _log.warning('Fetch failed: $e');
    }
  }

  Future<void> log(LogRequest request) async {
    _log.info(
      'Logging dose: ${request.value} ${request.unit.name} from ${request.source.name}',
    );
    try {
      await _api.logDose(request);
      _log.info('Dose logged, refreshing...');
      await getStatus();
    } on Exception catch (e) {
      _log.warning('Log dose failed: $e');
    }
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _TaperInherited(status: status, child: widget.child);
  }
}

class _TaperInherited extends InheritedWidget {
  const _TaperInherited({required this.status, required super.child});

  final Status? status;

  @override
  bool updateShouldNotify(covariant _TaperInherited oldWidget) {
    return oldWidget.status != status;
  }
}
