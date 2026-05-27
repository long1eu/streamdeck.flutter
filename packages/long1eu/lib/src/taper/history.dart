import 'dart:async';

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:long1eu/src/taper/widgets/background.dart';
import 'package:long1eu/src/taper/widgets/loading.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const _pageSize = 20;

class TaperHistoryAction extends StatefulWidget {
  const TaperHistoryAction({super.key});

  @override
  State<TaperHistoryAction> createState() => _TaperHistoryActionState();
}

class _TaperHistoryActionState extends State<TaperHistoryAction> with StreamDeckMixin {
  final _scrollController = FixedExtentScrollController();
  final _entries = <HistoryEntry>[];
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
          _hasMore = entries.length >= _pageSize;
          _loading = false;
        });
        _scrollController.jumpToItem(0);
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
        final current = _scrollController.selectedItem;
        final next = (current + payload.ticks).clamp(0, _entries.length - 1);
        // Load more when near the end.
        if (next >= _entries.length - 3) _fetchMore();
        _scrollController.animateToItem(next, duration: const Duration(milliseconds: 150), curve: Curves.easeOut);
      case TouchTapEvent():
        _fetchInitial();
      default:
        break;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Colors.cyan;
    return StreamDeckAction(
      animating: true,
      builder: (context) {
        if (_loading) {
          return TaperBackground(
            glowColor: color,
            child: TapperLoadingIndicator(color: color),
          );
        }
        if (_entries.isEmpty) {
          return const TaperBackground(
            child: Center(
              child: Text('no history', style: TextStyle(color: Colors.white38, fontSize: 14)),
            ),
          );
        }

        return TaperBackground(
          glowColor: color,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Center selection indicator card (Glassmorphism highlight capsule)
              IgnorePointer(
                child: Container(
                  height: 42,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: color.withAlpha(15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: color.withAlpha(50), width: 1.0),
                    boxShadow: [
                      BoxShadow(
                        color: color.withAlpha(5),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),
              // ListWheelScrollView
              ListWheelScrollView.useDelegate(
                controller: _scrollController,
                itemExtent: 48,
                diameterRatio: 1.5,
                perspective: 0.003,
                physics: const NeverScrollableScrollPhysics(),
                childDelegate: ListWheelChildBuilderDelegate(
                  childCount: _entries.length,
                  builder: (context, index) {
                    return _HistoryItem(entry: _entries[index], color: color);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HistoryItem extends StatelessWidget {
  const _HistoryItem({required this.entry, required this.color});

  final HistoryEntry entry;
  final Color color;

  @override
  Widget build(BuildContext context) {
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

    final sourceColor = switch (entry.source) {
      Source.diluted => Colors.orangeAccent,
      Source.stock => Colors.greenAccent,
      Source.solid => Colors.blueAccent,
    };

    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: sourceColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 3),
              Text(
                entry.unit.name,
                style: TextStyle(
                  color: sourceColor.withAlpha(180),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 1),
          Text(
            '$timeLabel  ·  ${entry.route.name.toUpperCase()}',
            style: const TextStyle(
              color: Colors.white38,
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
