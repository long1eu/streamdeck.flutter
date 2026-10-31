import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/layout.dart';

/// Builds the full per-device grid of actions, including empty placeholders
/// for unfilled key and encoder slots, from the client's raw [actions] and
/// [devices].
///
/// Real actions (from `willAppear`) are placed at their coordinates; empty
/// slots get a placeholder with an empty `action` field and a synthetic
/// context ID. Encoder slot counts come from [Layout.forDevice]; key slots
/// use the device-reported grid size, which reflects the grid the user
/// actually configured (e.g. Mobile is 3×2, not 8×8).
Map<String, List<ActionInfo>> buildGrid(Map<String, ActionInfo> actions, Map<String, DeviceInfo> devices) {
  final byDevice = <String, List<ActionInfo>>{};
  for (final action in actions.values) {
    byDevice.putIfAbsent(action.device, () => []).add(action);
  }

  final grid = <String, List<ActionInfo>>{};
  for (final entry in devices.entries) {
    final deviceId = entry.key;
    final device = entry.value;
    final layout = Layout.forDevice(device.type);
    final deviceActions = byDevice[deviceId] ?? [];
    final slots = <ActionInfo>[];

    final columns = device.size.columns;
    final rows = device.size.rows;
    for (var row = 0; row < rows; row++) {
      for (var col = 0; col < columns; col++) {
        final existing = deviceActions.cast<ActionInfo?>().firstWhere(
          (a) =>
              a!.payload.controller != Controller.encoder &&
              a.payload.coordinates.column == col &&
              a.payload.coordinates.row == row,
          orElse: () => null,
        );
        slots.add(
          existing ??
              ActionInfo(
                action: '',
                context: '_empty_${deviceId}_keypad_${col}_$row',
                device: deviceId,
                payload: ActionPayload(
                  coordinates: Coordinates(column: col, row: row),
                  controller: Controller.keypad,
                ),
              ),
        );
      }
    }

    final encoderCols = layout?.encoders ?? 0;
    for (var col = 0; col < encoderCols; col++) {
      final existing = deviceActions.cast<ActionInfo?>().firstWhere(
        (a) => a!.payload.controller == Controller.encoder && a.payload.coordinates.column == col,
        orElse: () => null,
      );
      slots.add(
        existing ??
            ActionInfo(
              action: '',
              context: '_empty_${deviceId}_encoder_${col}_0',
              device: deviceId,
              payload: ActionPayload(
                coordinates: Coordinates(column: col, row: 0),
                controller: Controller.encoder,
              ),
            ),
      );
    }

    grid[deviceId] = slots;
  }
  return grid;
}
