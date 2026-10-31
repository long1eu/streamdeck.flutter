# long1eu Stream Deck plugin — TypeScript / official SDK

**Date:** 2026-06-28
**Status:** Design (awaiting review)

## Overview

A TypeScript version of the `long1eu` Stream Deck plugin, built on Elgato's
**official SDK** (`@elgato/streamdeck` + the `streamdeck` CLI) instead of the
existing headless-Flutter renderer. It is an exploratory, learning-oriented
build that runs **side-by-side** with the Flutter plugin (distinct UUID), not a
replacement.

The plugin targets the **Stream Deck +** (4×2 keys + 4 dials with 200×100
touchscreen strips), matching the Flutter plugin's target.

## Goals

- Recreate the current Flutter plugin's three actions on the official SDK.
- Match the existing visual design (the Figma component system: near-black base,
  frosted glass surface, two-corner white glow, value text, route/preset badge).
- Reuse the existing data sources (Home Assistant, taper REST API).
- Stay within the user's global Node/TypeScript standards.

## Non-goals (out of scope for this spec)

- Animation and counter actions — dropped from the Flutter plugin in commit
  `487fd44`; not ported now (can be added later).
- The `quality` diagnostic action.
- Marketplace publishing, real-time shader refraction (SVG mocks the frosted
  look, same constraint as Figma).

## Scope — actions

The Flutter `main.dart` registers exactly three actions; the TS plugin mirrors
them:

| Action | id | Controllers | Data |
|--------|----|----|------|
| Taper (dose) | `taper` | Encoder + Keypad | taper REST API |
| Desk — Height | `desk-height` | Encoder + Keypad | Home Assistant WS |
| Air Conditioner | `air-conditioner` | Encoder | Home Assistant WS |

## Architecture

A single plugin with each unit independently understandable and testable.

```
streamdeck-ts/
  *.sdPlugin/
    manifest.json            # 3 actions, Controllers per action
    bin/                     # rollup output
    imgs/                    # action/category icons
    ui/                      # property inspectors (sdpi-components)
  src/
    plugin.ts                # entry: register actions, connect()
    actions/
      taper.ts               # TaperAction extends SingletonAction
      desk.ts                # DeskAction
      ac.ts                  # AcAction
    render/                  # SVG design system (mirrors Figma)
      tile.ts                # base + glass surface + two-corner glow
      badge.ts               # route badge / preset badge
      text.ts                # value text, fitted
      svg.ts                 # toDataUri, key + dial image helpers
    data/
      ha-client.ts           # Home Assistant WebSocket client
      taper-client.ts        # taper REST client
      secrets.ts             # load .env / global-settings credentials
  .env.example
  package.json, tsconfig.json, rollup.config.mjs
```

### Actions

Each action is a `SingletonAction` decorated with `@action({ UUID })`. Handlers:
`onWillAppear` (render initial state, subscribe to data), `onWillDisappear`
(unsubscribe), `onDialRotate` / `onDialDown` / `onDialUp` / `onTouchTap`
(encoder), `onKeyDown` (keypad), `onDidReceiveSettings`. Action UUIDs are the
plugin UUID + short id (e.g. `eu.long1.streamdeck.ts.taper`).

Behaviour mirrors the Flutter actions (e.g. desk: dial = target height, press =
move, touch left/right = sit/stand; entities
`sensor.desk_controller_height`, `number.desk_controller_target_height`,
`button.desk_controller_sit` / `_stand`, `number.desk_controller_sitting_height`
/ `_standing_height`).

### Rendering — `render/`

Pure-TypeScript SVG generation, no native dependencies. Functions return SVG
strings composed into a tile, then `toDataUri()` → `image/svg+xml;base64`.

- **Keys:** `action.setImage(dataUri)`.
- **Dial touchscreen (200×100):** a custom feedback layout containing one
  full-bleed image item; the same renderer fills it.
- Visual primitives mirror the Figma components: base `#05070B`, glass surface
  (white ~3% fill + ~10% stroke, `feGaussianBlur` for the frosted edge),
  two-corner white radial glow, fitted value text, outlined accent badge.
- The frosted look is a mock (gradients + blur); real shader refraction is out
  of scope, identical to the Figma constraint.

### Data — `data/`

- **`HaClient`** — Home Assistant WebSocket via `home-assistant-js-websocket`:
  authenticate with a long-lived token, subscribe to entity state changes,
  reconnect with backoff. Used by desk + AC.
- **`TaperClient`** — REST client (`fetch`) for dose read/log.
- **`secrets.ts`** — credentials (HA URL/token, taper base URL) from a gitignored
  `.env`, overridable at runtime via plugin **global settings** (mirrors the
  Flutter `secrets.dart` + `updateCredentials`). `.env.example` is committed.

### Property inspectors — `ui/`

One HTML PI per action using `sdpi-components` (e.g. dose route, glass style, HA
credentials).

## Error handling

- Data clients fail soft: render a `--` / loading tile when no data is
  available, never crash the action.
- Reconnect with backoff on WS drop; auth failure renders a clear tile state and
  logs via `streamDeck.logger`.
- All thrown errors are caught at the action handler boundary and logged with
  context (action id, event).

## Testing (vitest)

- `render/`: assert SVG structure / snapshot key + dial output for each state.
- `data/`: `HaClient` and `TaperClient` against mocked WebSocket / HTTP, covering
  reconnect and auth-failure paths.
- Settings parsing and the secrets fallback chain (.env → global settings).
- Test behaviour, not implementation; cover the empty/loading/error edges.

## Build structure (maps to implementation tasks)

| # | Task | Depends on |
|---|------|-----------|
| 1 | **Base** — scaffold (`streamdeck create`), manifest (3 actions), tooling (oxlint, oxfmt, vitest, tsc, pnpm), `.env.example`, plugin skeleton | — |
| 2 | **`render/`** — SVG design system + key/dial helpers + tests | 1 |
| 3 | **`data/`** — `HaClient`, `TaperClient`, `secrets` + tests | 1 |
| 4 | **Taper action** + its PI | 2, 3 |
| 5 | **Desk action** + its PI | 2, 3 |
| 6 | **AC action** + its PI | 2, 3 |

Task 1 is sequential. Tasks 2 and 3 can run in parallel after it; tasks 4–6 can
run in parallel after 2 and 3 (each in its own git worktree — they touch
separate files).

## Global constraints

- Node 24 LTS, ESM only (`"type": "module"`), TypeScript strict (all strictness
  flags from the global standard).
- Tooling: `oxlint`, `oxfmt`, `vitest`, `tsc --noEmit`; **pnpm** with pinned exact
  versions, `minimumReleaseAge`, `ignore-scripts`.
- Absolute imports, ≤100 lines/function, ≤100-char lines, zero warnings.
- Never commit secrets; `.env` gitignored, `.env.example` committed.
- Plugin UUID `eu.long1.streamdeck.ts`, distinct from `…flutter` (side-by-side).

## Assumptions to confirm

1. Project location: `coding/streamdeck-ts/` (new dir, its own git repo).
2. Plugin UUID: `eu.long1.streamdeck.ts`.
3. Action set: the three current actions only (taper, desk, AC); animation /
   counter / quality deferred.
