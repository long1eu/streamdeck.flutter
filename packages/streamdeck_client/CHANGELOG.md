## 0.4.1

### Fixed
- Decode unknown `DeviceData.type` values to `DeviceType.unknown` instead of throwing. The Stream Deck app reports newer device types this enum predates (e.g. "MCP Actions", type 14); previously a single unrecognized device in the registration `-info` crashed `ConnectionInfo.fromArgs` at plugin startup.

## 0.4.0

### Breaking
- Remove the manifest models (`Manifest`, `ManifestAction`, `ManifestState`, `ManifestEncoder`, `ControllerType`, etc.). They moved to `streamdeck_flutter`, where the plugin layer is their only consumer.
- Remove `Layout` (and `Layout.forDevice`/`fromDevice`/`sdPlus`). Device render geometry is a rendering concern and moved to `streamdeck_flutter`; device grid size is available from `DeviceData.size`.
- Remove `grid` / `gridValue` (the device grid with empty-slot placeholders). It moved to `streamdeck_flutter` as `buildGrid(actions, devices)`. The client now exposes only raw `actions` and `devices`.

The client is now strictly the Stream Deck protocol — connection, events, commands, and raw action/device state — with no Flutter dependency.

### Added
- `setImage` / `setFeedback` take a `mimeType` parameter (default `image/png`) so callers can send JPEG (`image/jpeg`) or other formats.

## 0.3.1

### Changed
- `setSettings` and `setGlobalSettings` accept any object with `toJson()` in addition to `Map<String, dynamic>`.

## 0.3.0

### Breaking
- Remove `builder` field from `ManifestAction` and `ManifestState`.
- Remove `DialPressEvent` — use `DialDownEvent` / `DialUpEvent` instead.
- `getGlobalSettings` no longer takes a context parameter.

### Added
- Client factory caches instances by port — same `ConnectionInfo` returns the same client.
- `grid` / `gridValue` stream with full device grid including empty slot placeholders.
- `getResources` and `getSecrets` request/response commands.
- `deviceDidChange` event handling to update device info live.
- `Layout` equality (`==` / `hashCode`).
- `ContextPayload.resources` field.

### Fixed
- `_ScopedClient.eventsFor()` falls back to scoped context.
- `_handleDisconnect` no longer writes to closed subjects after dispose.
- `setGlobalSettings` / `getGlobalSettings` use plugin UUID as context.
- Client cache cleanup on `dispose()`.

## 0.2.0

- Remove `DialPressEvent`, add `DialDownEvent` / `DialUpEvent`.
- Client factory caches instances by port.
- `getGlobalSettings` no longer requires context.
- Add grid stream, `getResources`, `getSecrets`.

## 0.1.1

- Flatten directory structure and regenerate freezed outputs.
- Format all code to 120-char line width.

## 0.1.0

- Initial release.
- WebSocket client with auto-reconnection (exponential backoff).
- Full Stream Deck protocol: all received events and sent commands.
- Freezed models for events, payloads, manifest, and device info.
- Scoped client for action-level context auto-fill.
- Device layout constants for all Stream Deck models.
