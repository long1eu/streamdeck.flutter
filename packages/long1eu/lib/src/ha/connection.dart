import 'package:long1eu/src/ha/client.dart';
import 'package:long1eu/src/ha/secrets.dart';

HaosClient? _haInstance;

/// Shared Home Assistant connection used by every long1eu action that talks to
/// HA (desk, air conditioner, …). A single WebSocket, one cache of states.
HaosClient get ha => _haInstance ??= HaosClient(url: haWsUrl, token: haToken);
