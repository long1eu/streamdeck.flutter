/// Template for `secrets.dart` (which is gitignored).
///
/// Copy this file to `secrets.dart` and fill in your own values, or rely on the
/// `--dart-define` build flags shown below. Never commit a real token.
///
///   cp secrets.example.dart secrets.dart
///
/// Or supply at build time:
///   flutter build ... --dart-define=HA_WS_URL=ws://host:8123/api/websocket \
///                     `--dart-define=HA_TOKEN=your-long-lived-token`
const haWsUrl = String.fromEnvironment(
  'HA_WS_URL',
  defaultValue: 'ws://YOUR_HOME_ASSISTANT_HOST:8123/api/websocket',
);
const haToken = String.fromEnvironment('HA_TOKEN');
