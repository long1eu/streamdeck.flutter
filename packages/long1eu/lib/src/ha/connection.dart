import 'package:long1eu/src/ha/client.dart';

const haWsUrl = 'ws://192.168.0.231:8123/api/websocket';
const haToken =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJlMTYzMjA5Y2E4Njk0OTBjYTk5MDNlYTliOWYxMzdjNCIsImlhdCI6MTc2MjMyNjA0MSwiZXhwIjoyMDc3Njg2MDQxfQ.ZAkpS8LPgInRSUKW76GIoNTDt3qIjuUJ-xAGUj72864';

HaosClient? _haInstance;

/// Shared Home Assistant connection used by every long1eu action that talks to
/// HA (desk, air conditioner, …). A single WebSocket, one cache of states.
HaosClient get ha => _haInstance ??= HaosClient(url: haWsUrl, token: haToken);
