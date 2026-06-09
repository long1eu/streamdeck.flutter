import 'dart:async';

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:long1eu/src/taper/widgets/background.dart';
import 'package:long1eu/src/taper/widgets/dose_split.dart';
import 'package:long1eu/src/taper/widgets/loading.dart';
import 'package:long1eu/src/taper/widgets/route_badge.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const _pageSize = 20;

class TaperHistoryAction extends StatefulWidget {
  const TaperHistoryAction({super.key});

  @override
  State<TaperHistoryAction> createState() => _TaperHistoryActionState();
}

class _TaperHistoryActionState extends State<TaperHistoryAction> with StreamDeckMixin {
  final _entries = <HistoryEntry>[];
  int _selected = 0;
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  double? _lastTodayMg;
  StreamSubscription<CommonReceivedEvent>? _sub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sub == null) {
      _sub = client.eventsFor().listen(_onEvent);
      _fetchInitial();
    }

    final status = TaperProvider.statusOf(context);
    final todayMg = status?.total.today.toDouble();
    if (_lastTodayMg != null && todayMg != _lastTodayMg) {
      _fetchInitial();
    }
    _lastTodayMg = todayMg;
  }

  Future<void> _fetchInitial() async {
    try {
      final api = TaperProvider.apiOf(context);
      final entries = await api.getHistory(limit: _pageSize);
      if (mounted) {
        setState(() {
          _entries
            ..clear()
            ..addAll(entries);
          _selected = 0;
          _hasMore = entries.length >= _pageSize;
          _loading = false;
        });
      }
    } on Exception catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _fetchMore() async {
    if (_loadingMore || !_hasMore) return;
    _loadingMore = true;
    try {
      final api = TaperProvider.apiOf(context);
      final entries = await api.getHistory(limit: _pageSize, offset: _entries.length);
      if (mounted) {
        setState(() {
          _entries.addAll(entries);
          _hasMore = entries.length >= _pageSize;
        });
      }
    } on Exception catch (_) {
      // Silently fail, user can retry by scrolling again.
    }
    _loadingMore = false;
  }

  void _onEvent(CommonReceivedEvent event) {
    switch (event) {
      case DialRotateEvent(:final payload):
        if (_entries.isEmpty) return;
        final next = (_selected + payload.ticks).clamp(0, _entries.length - 1);
        if (next >= _entries.length - 3) _fetchMore();
        setState(() => _selected = next);
      case TouchTapEvent():
        _fetchInitial();
      default:
        break;
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;
    return StreamDeckAction(
      builder: (context) {
        if (_loading) {
          return TaperBackground(glowColor: color, child: TapperLoadingIndicator(color: color));
        }
        if (_entries.isEmpty) {
          final theme = Theme.of(context);
          return TaperBackground(
            child: Center(
              child: Text(
                'no history',
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          );
        }

        final index = _selected.clamp(0, _entries.length - 1);
        return _EntryView(entry: _entries[index]);
      },
    );
  }
}

/// One past dose, in the same two-cell split as the dose dial: amount + time on
/// the left, route on the right, accent tracking the route colour.
class _EntryView extends StatelessWidget {
  const _EntryView({required this.entry});

  final HistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = routeColor(entry.route);

    final local = entry.time.toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final entryDay = DateTime(local.year, local.month, local.day);
    final diff = today.difference(entryDay).inDays;
    final hm =
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
    final timeLabel = switch (diff) {
      0 => hm,
      1 => 'yday $hm',
      _ => '${local.day}/${local.month} $hm',
    };

    final amount = entry.amount.truncateToDouble() == entry.amount
        ? entry.amount.toInt().toString()
        : entry.amount.toStringAsFixed(1);

    return DoseSplit(
      color: color,
      left: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '$amount ${entry.unit.name}',
          maxLines: 1,
          style: TextStyle(color: color, fontSize: 30, fontWeight: FontWeight.w500, letterSpacing: 0.5),
        ),
      ),
      right: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RouteBadge(route: entry.route, color: color),
            const SizedBox(height: 4),
            Text(
              timeLabel,
              maxLines: 1,
              style: TextStyle(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
