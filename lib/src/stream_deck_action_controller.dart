import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/src/stream_deck_client.dart';
import 'package:streamdeck_flutter/src/stream_deck_event.dart';

class StreamDeckActionController {
  final _events = PublishSubject<StreamDeckEvent>();
  final _settings = BehaviorSubject<Map<String, dynamic>>.seeded({});
  bool _disposed = false;

  /// Set by the framework during registration. Use the convenience
  /// methods below instead of accessing [client] directly.
  StreamDeckClient? client;

  /// The unique instance ID for this action on the Stream Deck board.
  String? instanceId;

  /// The action type UUID (e.g. `com.example.myaction`).
  String? actionId;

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

  void setSettings(Map<String, dynamic> settings) {
    client!.setSettings(context: instanceId!, settings: settings);
  }

  void showAlert() {
    client!.showAlert(context: instanceId!);
  }

  void showOk() {
    client!.showOk(context: instanceId!);
  }

  void setFeedbackLayout(String layout) {
    client!.setFeedbackLayout(context: instanceId!, layout: layout);
  }

  void sendToPropertyInspector(Map<String, dynamic> payload) {
    client!.sendToPropertyInspector(
      action: actionId!,
      context: instanceId!,
      payload: payload,
    );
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
