# Air Conditioner action (long1eu)

A Stream Deck + action that controls the Home Assistant air conditioner
(`climate.air_contidioner`). Full control — target temperature, power, HVAC mode,
and fan speed — driven from the encoder, plus a simple power-toggle key.

## Target device

Discovered from HA (`climate.air_contidioner`, friendly name "Air Contidioner"):

- `hvac_modes`: `off, auto, cool, dry, heat, fan_only`
- `fan_modes`: `silent, low, medium, high, full, auto`
- temperature range 16–30, step **0.5**
- also exposes `swing_modes` — **out of scope** for this action
- the entity id contains a typo ("contidioner"); it is used verbatim since it must match HA

Capabilities (`hvac_modes`, `fan_modes`, `min_temp`/`max_temp`/`target_temp_step`) are
read from the entity's attributes at runtime, with the values above as fallbacks, so the
action adapts if HA changes.

## Architecture

The reusable HA layer currently lives under `desk/`, but the AC needs it too. Extract a
shared `ha/` module and have both categories depend on it (one WS connection, the
connection config defined once, no `air → desk` coupling).

```
lib/src/
  ha/                      # extracted shared HA layer (moved out of desk/)
    connection.dart        # HA url + token + the shared `ha` HaosClient singleton
    client.dart            # HaosClient (moved from desk/data/client.dart)
    models/
      entity.dart          # Entity (moved from desk/data/models/)
      events.dart          # StateChanged / Event (moved from desk/data/models/)
  air/
    air_conditioner.dart   # AirConditionerAction (encoder + keypad)
    data/models/
      ac_settings.dart     # freezed; last-known state persisted via SD settings
    widgets/
      ac_status.dart       # encoder status / focused-field view
      ac_power_key.dart    # keypad on/off tile
```

`desk/` is updated to import `HaosClient`, `Entity`, `events`, and the connection
config from `ha/`. `desk_settings.dart` stays in `desk/`. No desk behavior changes.

## Interaction

### Encoder — focus-cycle

State: `focus ∈ {temp, mode, fan}` (default `temp`), plus a transient editing flag.

- **Rotate** edits the focused field:
  - `temp`: target ± 0.5, clamped to 16–30
  - `mode`: cycles the active modes `auto → cool → dry → heat → fan_only` (hvac_modes minus `off`)
  - `fan`: cycles `silent → low → medium → high → full → auto`
- **Push** (dial down) cycles focus `temp → mode → fan → temp`
- **Touch** toggles power: off ⇒ `set_hvac_mode(off)`; on ⇒ restore the last active mode
- **~1s idle after an edit → commit** the matching service call (one call after the user
  stops turning, not per tick). Power toggles commit immediately.

```
TEMP focus         MODE focus          FAN focus            OFF
┌────────────┐    ┌────────────┐     ┌────────────┐      ┌──────────┐
│ now 20°     │    │ now 20°     │     │ now 20°     │      │   OFF    │  (dimmed)
│ [21.0°] cool│    │ 21° [COOL]  │     │ 21° cool    │      │  20° now │
│ fan high    │    │ fan high    │     │ fan [HIGH]  │      └──────────┘
└────────────┘    └────────────┘     └────────────┘
```

### Keypad — power key

Tap toggles power. Tile shows ON (tinted, with current temp + mode) vs OFF (dimmed power
glyph). Same power semantics as the encoder touch.

## Data flow

1. Mount → load persisted `AcSettings` and render immediately (last-known).
2. `ha.connect()` → read `climate.air_contidioner` state → update.
3. Subscribe `state_changed` for the entity → update on every change → persist `AcSettings`
   to SD settings.

`AcSettings` (freezed): `currentTemp`, `targetTemp`, `hvacMode` (raw, may be `off`),
`fan`, `lastActiveMode` (last non-`off` mode, used to restore power). On/off is derived
(`hvacMode != 'off'`); the focused "mode" field cycles only the non-`off` modes.

Services via `HaosClient.callService('climate', …)`:

- `set_temperature` `{temperature}`
- `set_hvac_mode` `{hvac_mode}`
- `set_fan_mode` `{fan_mode}`

## Error handling

- HA disconnected → show last-known state dimmed; `HaosClient` auto-reconnects.
- Entity missing/unavailable → show `--`.

## Testing

Pure logic, mock `HaosClient` (as the tapper/desk tests do):

- temp step + clamp (16–30, step 0.5)
- mode and fan cycle wraparound
- focus cycling order
- power toggle restores `lastActiveMode`
- `AcSettings` JSON round-trip
- widget test: rotate / push / touch invoke the correct `climate` services

## Manifest

`ManifestAction(id: 'air-conditioner', name: 'Air Conditioner')`, both controllers
(keypad + encoder), encoder trigger labels — rotate "Adjust", push "Switch field",
touch "Power". Added to `main.dart`. No property inspector (entity fixed in code, like
desk). Reuses an existing `res/images` glyph for the icon.

## Notes

- The HA long-lived token is committed in source (pre-existing in `desk_height.dart`).
  Extracting it to `ha/connection.dart` keeps it as-is — no new exposure, but flagged.
