import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/src/stream_deck_event.dart';

class StreamDeckActionController {
  final _events = PublishSubject<StreamDeckEvent>();
  final _settings = BehaviorSubject<Map<String, dynamic>>.seeded({});
  bool _disposed = false;

  Stream<StreamDeckEvent> get events => _events.stream;

  ValueStream<Map<String, dynamic>> get settings => _settings.stream;

  void addEvent(StreamDeckEvent event) {
    if (_disposed) {
      return;
    }
    _events.add(event);
  }

  void updateSettings(Map<String, dynamic> settings) {
    if (_disposed) {
      return;
    }
    _settings.add(settings);
  }

  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _events.close();
    _settings.close();
  }
}
