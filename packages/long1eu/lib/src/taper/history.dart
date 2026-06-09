import 'dart:async';

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:long1eu/src/taper/widgets/background.dart';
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

        final selected = _selected.clamp(0, _entries.length - 1);
        return _TrendView(entries: _entries, selected: selected);
      },
    );
  }
}

/// A mini bar chart of recent doses (height = amount, colour = route), with the
/// selected bar lit up and its detail on the right. Rotating scrubs the cursor.
class _TrendView extends StatelessWidget {
  const _TrendView({required this.entries, required this.selected});

  final List<HistoryEntry> entries;
  final int selected;

  static const int _maxBars = 14;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // A window of bars centred on the selected entry, scrolling as it moves.
    final count = entries.length < _maxBars ? entries.length : _maxBars;
    final maxStart = entries.length - count;
    var start = selected - count ~/ 2;
    start = start.clamp(0, maxStart < 0 ? 0 : maxStart);
    final window = entries.sublist(start, start + count);

    var maxAmount = 0.0;
    for (final e in window) {
      if (e.amount > maxAmount) maxAmount = e.amount;
    }

    final sel = entries[selected];
    final selColor = routeColor(sel.route);

    final local = sel.time.toLocal();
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
    final amount = sel.amount.truncateToDouble() == sel.amount
        ? sel.amount.toInt().toString()
        : sel.amount.toStringAsFixed(1);

    return TaperBackground(
      glowColor: selColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$amount ${sel.unit.name}',
                      maxLines: 1,
                      style: TextStyle(color: selColor, fontSize: 26, fontWeight: FontWeight.w600, letterSpacing: 0.5),
                    ),
                  ),
                  const SizedBox(height: 3),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$timeLabel · ${sel.route.label.toUpperCase()}',
                      maxLines: 1,
                      style: TextStyle(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: CustomPaint(
                painter: _TrendBarsPainter(
                  bars: [for (final e in window) (amount: e.amount, color: routeColor(e.route))],
                  selectedIndex: selected - start,
                  maxAmount: maxAmount,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrendBarsPainter extends CustomPainter {
  _TrendBarsPainter({required this.bars, required this.selectedIndex, required this.maxAmount});

  final List<({double amount, Color color})> bars;
  final int selectedIndex;
  final double maxAmount;

  @override
  void paint(Canvas canvas, Size size) {
    final n = bars.length;
    if (n == 0) return;
    final slot = size.width / n;
    final baseWidth = slot * 0.55;
    const topInset = 6.0;
    final fullHeight = size.height - topInset;

    for (var i = 0; i < n; i++) {
      final selected = i == selectedIndex;
      final raw = maxAmount > 0 ? bars[i].amount / maxAmount : 0.0;
      final height = raw.clamp(0.12, 1.0) * fullHeight;
      final width = selected ? baseWidth * 1.35 : baseWidth;
      final x = slot * i + (slot - width) / 2;
      final y = size.height - height;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(x, y, width, height),
          topLeft: const Radius.circular(2),
          topRight: const Radius.circular(2),
        ),
        Paint()..color = bars[i].color.withValues(alpha: selected ? 1.0 : 0.4),
      );
    }
  }

  @override
  bool shouldRepaint(_TrendBarsPainter old) => true;
}
