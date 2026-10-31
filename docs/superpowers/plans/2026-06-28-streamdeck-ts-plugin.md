# long1eu Stream Deck Plugin (TypeScript) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Recreate the `long1eu` Stream Deck plugin's three actions (taper, desk-height, air-conditioner) on Elgato's official TypeScript SDK, rendering tiles as SVG.

**Architecture:** One official-SDK plugin. Each action is a `SingletonAction`. A shared `render/` module generates SVG tile images (mirroring the Figma design system) for keys and the dial touchscreen; a shared `data/` module wraps Home Assistant (WebSocket) and the taper REST API. Credentials load from a gitignored `.env`, overridable via plugin global settings.

**Tech Stack:** Node 24, TypeScript (strict, ESM), `@elgato/streamdeck`, `@elgato/cli`, `home-assistant-js-websocket`, `sdpi-components`, Rollup, `oxlint`, `oxfmt`, `vitest`, pnpm.

## Global Constraints

- Node 24 LTS; ESM only (`"type": "module"`); TypeScript strict — enable `strict`, `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes`, `noImplicitOverride`, `noPropertyAccessFromIndexSignature`, `verbatimModuleSyntax`, `isolatedModules`.
- Tooling: `oxlint`, `oxfmt`, `vitest`, `tsc --noEmit`. Enable oxlint `typescript`, `import`, `unicorn` plugins.
- pnpm: pin exact versions (no `^`/`~`); `pnpm config set minimumReleaseAge 1440`; `pnpm config set ignore-scripts true`. **Look up current stable versions when adding deps — never invent version numbers.**
- Absolute imports only; ≤100 lines/function; ≤100-char lines; zero warnings from any tool.
- Plugin UUID `eu.long1.streamdeck.ts`; action UUIDs are that prefix + `.<id>` (`.taper`, `.desk-height`, `.air-conditioner`).
- Target device: Stream Deck + — keys 2x ≈ 144×144, dial touchscreen strip 200×100 (2x 400×200).
- Never commit secrets: `.env` is gitignored, `.env.example` is committed.
- Base palette: tile base `#05070B`; glass surface white 3% fill + white 10% stroke, corner radius 22; two-corner white radial glow (top-left + bottom-right). Route accents: ORAL `#FF7043`, IV `#4FC3F7`, IM `#80CBC4`, BUF `#CE93D8`. Desk green `#30D158`; SIT `#4FC3F7`, STAND `#FF7043`.
- Reference implementation (mirror behavior/entities exactly): `packages/long1eu/lib/src/` in the Flutter repo — `taper/`, `desk/desk_height.dart`, `air/widgets/ac_status.dart`, `ha/client.dart`, `widgets/liquid_glass.dart`.

---

### Task 1: Base — scaffold, tooling, manifest, plugin entry

**Files:**
- Create: whole `coding/streamdeck-ts/` project (scaffolded), then overwrite `package.json`, `tsconfig.json`, add `.oxlintrc.json`, `.npmrc`, `.env.example`, `.gitignore`
- Create: `eu.long1.streamdeck.ts.sdPlugin/manifest.json`
- Create: `src/plugin.ts`
- Create: `docs/superpowers/specs/2026-06-28-streamdeck-ts-plugin-design.md` (copy the approved spec into the new repo)

**Interfaces:**
- Produces: a buildable plugin skeleton — `streamDeck` connected, `npm run build`/`watch` work, manifest declares 3 actions with `Controllers` (`taper`: Keypad+Encoder; `desk-height`: Keypad+Encoder; `air-conditioner`: Encoder). No action logic yet (handlers are empty stubs that log).

- [ ] **Step 1: Install the CLI and scaffold** — `npm i -g @elgato/cli`, then `cd coding && streamdeck create` answering: author `long1eu`, name `long1eu`, UUID `eu.long1.streamdeck.ts`, dir `streamdeck-ts`. Confirm `streamdeck-ts/` exists with `src/`, the `.sdPlugin/` bundle, `rollup.config.mjs`.
- [ ] **Step 2: `git init` and commit the raw scaffold** so later diffs are clean. Add a `.gitignore` containing at least `node_modules/`, `*.sdPlugin/bin/`, `*.sdPlugin/logs/`, `.env`.
- [ ] **Step 3: Set TypeScript strictness** — overwrite `tsconfig.json` `compilerOptions` to include every flag in Global Constraints; keep the scaffold's `module`/`target`/`outDir`.
- [ ] **Step 4: Add tooling** — install pinned `oxlint`, `oxfmt`, `vitest` (look up current versions); add `.oxlintrc.json` enabling `typescript`/`import`/`unicorn`; add scripts `lint`, `format`, `test`, `typecheck` to `package.json`; set `.npmrc`/pnpm config per Global Constraints.
- [ ] **Step 5: Write the manifest** — `manifest.json` with the 3 actions, each with `UUID`, `Name`, `Controllers`, `States` (one state, `Image` placeholder), and (for encoder actions) an `Encoder` block. Stream Deck `7.1` minimum, Node 24 runtime.
- [ ] **Step 6: Write `src/plugin.ts`** — register three placeholder action instances and `streamDeck.connect()`:

```ts
import streamDeck from "@elgato/streamdeck";
import { TaperAction } from "./actions/taper.js";
import { DeskAction } from "./actions/desk.js";
import { AcAction } from "./actions/ac.js";

streamDeck.actions.registerAction(new TaperAction());
streamDeck.actions.registerAction(new DeskAction());
streamDeck.actions.registerAction(new AcAction());
streamDeck.connect();
```

- [ ] **Step 7: Stub the three action files** — each a `SingletonAction` subclass with `@action({ UUID: "eu.long1.streamdeck.ts.<id>" })` and an `onWillAppear` that calls `ev.action.setTitle("…")` (proves wiring). No real logic.
- [ ] **Step 8: Build + install** — `npm run build`; confirm Stream Deck shows the three actions and placeholder titles render on the device.
- [ ] **Step 9: Commit** — `git add -A && git commit -m "chore: scaffold official-SDK plugin with 3 stub actions"`.

---

### Task 2: `render/` — SVG design system

**Files:**
- Create: `src/render/svg.ts`, `src/render/tile.ts`, `src/render/badge.ts`, `src/render/text.ts`
- Test: `src/render/tile.test.ts`, `src/render/badge.test.ts`, `src/render/svg.test.ts`

**Interfaces (Produces — later tasks depend on these exact signatures):**

```ts
// svg.ts
export type Size = { w: number; h: number };
export const KEY: Size;      // { w: 144, h: 144 }
export const STRIP: Size;    // { w: 200, h: 100 }
export function toDataUri(svg: string): string; // "data:image/svg+xml;base64,…"

// tile.ts
export type Cell = { content: string };          // inner SVG markup, already positioned
export type TileOpts = {
  size: Size;
  cells: 1 | 2;            // single surface or split
  glow?: string;          // hex, default white #FFFFFF
  children: string;       // SVG markup drawn on top of the glass
};
export function tile(opts: TileOpts): string;     // full <svg>…</svg> string

// text.ts
export function valueText(s: string, opts: { x: number; y: number; color: string; size?: number; align?: "left" | "center" }): string;

// badge.ts
export function badge(label: string, opts: { cx: number; cy: number; color: string }): string; // outlined pill, hugs label
```

- [ ] **Step 1: Write failing test for `toDataUri`** — `svg.test.ts`: asserts prefix `data:image/svg+xml;base64,` and that decoding round-trips the input string.
- [ ] **Step 2: Run it, verify FAIL** — `npx vitest run src/render/svg.test.ts` → fails (module/function missing).
- [ ] **Step 3: Implement `svg.ts`** — `Size` constants and `toDataUri` (`"data:image/svg+xml;base64," + Buffer.from(svg).toString("base64")`).
- [ ] **Step 4: Run, verify PASS.**
- [ ] **Step 5: Write failing test for `tile`** — `tile.test.ts`: `tile({ size: STRIP, cells: 2, children: "" })` returns a string starting `<svg` with `width="200"`, contains the base rect fill `#05070B`, two glass surface rects (radius 22, white fill-opacity ~0.03, white stroke-opacity ~0.1), and two radial-gradient glow defs (top-left + bottom-right). `cells: 1` returns one surface rect. Default glow is white; passing `glow:"#FF7043"` colors both glow stops.
- [ ] **Step 6: Run, verify FAIL.**
- [ ] **Step 7: Implement `tile.ts`** — compose the SVG: base rect, two radial-gradient `<defs>` + glow rects (top-left center ≈ (0.2,0.3), bottom-right center ≈ (0.93,0.98) of the box, transparent outer stop), one or two superellipse-approximated rounded rects for the glass surface(s) with `filter` `feGaussianBlur` edge, then `children`. Keep each helper ≤100 lines.
- [ ] **Step 8: Run, verify PASS.**
- [ ] **Step 9: Write + pass tests for `text.ts` and `badge.ts`** — `valueText` emits a `<text>` with the color/size/anchor; `badge` emits a rounded `<rect>` (stroke = color @ 0.5, width 1.2, radius 6) sized to the label plus padding with the label `<text>` (Inter Bold 16) centered at `(cx,cy)`. One failing test each, implement, pass.
- [ ] **Step 10: Commit** — `git commit -m "feat(render): SVG design system (tile, glow, badge, text)"`.

---

### Task 3: `data/` — Home Assistant + taper clients + secrets

**Files:**
- Create: `src/data/secrets.ts`, `src/data/ha-client.ts`, `src/data/taper-client.ts`
- Test: `src/data/ha-client.test.ts`, `src/data/taper-client.test.ts`, `src/data/secrets.test.ts`

**Interfaces (Produces):**

```ts
// secrets.ts
export type Credentials = { haUrl: string; haToken: string; taperBaseUrl: string };
export function loadCredentials(globalSettings?: Partial<Credentials>): Credentials; // global settings override .env

// ha-client.ts
export type EntityState = { entityId: string; state: string; numeric: number | null };
export class HaClient {
  constructor(creds: Pick<Credentials, "haUrl" | "haToken">);
  connect(): Promise<void>;                       // reconnects with backoff; never throws on drop
  state(entityId: string): EntityState | undefined;
  onChange(entityIds: string[], cb: () => void): () => void; // returns unsubscribe
  callService(domain: string, service: string, data: Record<string, unknown>): Promise<void>;
}

// taper-client.ts
export class TaperClient {
  constructor(baseUrl: string);
  getDose(): Promise<{ valueMg: number; route: string } | null>;
  logDose(valueMg: number, route: string): Promise<void>;
}
```

- [ ] **Step 1: Failing test for `loadCredentials`** — `secrets.test.ts`: with env vars set and no overrides, returns them; with a `globalSettings` override for `haToken`, the override wins; missing required value throws a clear error naming the field.
- [ ] **Step 2: Run, verify FAIL. Step 3: Implement `secrets.ts`** (read `process.env.HA_URL`/`HA_TOKEN`/`TAPER_BASE_URL`, merge overrides, validate). **Step 4: Pass.**
- [ ] **Step 5: Failing tests for `HaClient`** — mock `home-assistant-js-websocket` (`vi.mock`): `connect()` authenticates and subscribes; `state()` returns the latest cached `EntityState` with `numeric` parsed (`null` when non-numeric); `onChange` fires the callback on a state_changed event for a watched entity and the returned function unsubscribes; a socket-close triggers a reconnect attempt (assert the connect fn is called again) without throwing.
- [ ] **Step 6: Run, verify FAIL. Step 7: Implement `ha-client.ts`** wrapping `createConnection`/`subscribeEntities` with token auth and a backoff reconnect loop. **Step 8: Pass.**
- [ ] **Step 9: Failing + passing tests for `TaperClient`** — mock `fetch`: `getDose` parses a sample payload into `{ valueMg, route }` and returns `null` on non-OK; `logDose` POSTs the expected body. Implement against the taper REST shape used in `packages/long1eu/lib/src/taper/data/api.dart` (read it for the exact endpoints/fields).
- [ ] **Step 10: Commit** — `git commit -m "feat(data): HA websocket + taper REST clients + secrets"`.

---

### Task 4: Taper action

**Files:**
- Create: `src/actions/taper.ts` (replace stub), `eu.long1.streamdeck.ts.sdPlugin/ui/taper.html`
- Test: `src/actions/taper.test.ts`

**Interfaces:**
- Consumes: `tile`, `valueText`, `badge`, `toDataUri`, `STRIP`, `KEY` (Task 2); `TaperClient`, `loadCredentials` (Task 3).
- Behavior source of truth: `packages/long1eu/lib/src/taper/` (dose.dart, history.dart, provider.dart, widgets/) — mirror the dose value/units, route cycling, route accent colors, and the split-cell encoder layout (value cell + route badge cell) and the single-surface keypad layout.

- [ ] **Step 1: Failing render tests** — `taper.test.ts`: a pure `renderTaper(state)` helper returns an SVG data URI; for `{ valueMg: 25, route: "ORAL" }` the SVG contains `25` and an ORAL-orange badge; the dialing/saved/ml/loading states each produce their expected markers (mirror the Flutter states). Test the pure render function, not the SDK.
- [ ] **Step 2: Run, verify FAIL. Step 3: Implement `renderTaper` + the `TaperAction`** — `onWillAppear` loads creds, constructs `TaperClient`, renders current dose; `onDialRotate` adjusts value; `onDialDown` logs via `TaperClient.logDose` then shows the saved state; `onTouchTap` toggles unit / cycles route by tap x-position; keypad uses the single-surface layout. Encoder pushes images via the dial feedback layout; keypad via `setImage`. **Step 4: Pass.**
- [ ] **Step 5: Property inspector** — `ui/taper.html` with `sdpi-components` for any taper settings (e.g. default route). Wire `onDidReceiveSettings` to re-render.
- [ ] **Step 6: Build, verify on device** (encoder strip + key). **Step 7: Commit** — `git commit -m "feat(taper): dose action with SVG rendering"`.

---

### Task 5: Desk action

**Files:**
- Create: `src/actions/desk.ts` (replace stub), `eu.long1.streamdeck.ts.sdPlugin/ui/desk.html`
- Test: `src/actions/desk.test.ts`

**Interfaces:**
- Consumes: render (Task 2); `HaClient`, `loadCredentials` (Task 3).
- Behavior source of truth: `packages/long1eu/lib/src/desk/desk_height.dart`. Entities: `sensor.desk_controller_height`, `number.desk_controller_target_height`, `button.desk_controller_sit`, `button.desk_controller_stand`, `number.desk_controller_sitting_height`, `number.desk_controller_standing_height`. States: normal (`{height} cm` green + SIT/STAND badge by nearest preset), editing (`{target} cm` + `SET` green), moving (`{target} cm` + `MOVING` green), loading (`--`). Dial = target (clamp 67–130), press = set target / move, touch left/right = sit/stand.

- [ ] **Step 1: Failing render tests** — `desk.test.ts`: `renderDesk(state)` for `{ height: 75 }` near sit → contains `75 cm` (green) + `SIT` (blue); near stand → `STAND` (orange); editing → `SET`; moving → `MOVING`; `height == null` → `--`. The `cm` value auto-shrinks to fit the cell (assert it never exceeds the cell width budget).
- [ ] **Step 2: Run, verify FAIL. Step 3: Implement `renderDesk` + `DeskAction`** — subscribe to the entities via `HaClient.onChange`, re-render on change; map dial/press/touch to `callService` (`number.set_value`, `button.press`). **Step 4: Pass.**
- [ ] **Step 5: PI** — `ui/desk.html` for HA credentials (URL/token), persisted to global settings. **Step 6: Build + verify on device. Step 7: Commit** — `git commit -m "feat(desk): standing-desk action via HA websocket"`.

---

### Task 6: Air Conditioner action

**Files:**
- Create: `src/actions/ac.ts` (replace stub), `eu.long1.streamdeck.ts.sdPlugin/ui/ac.html`
- Test: `src/actions/ac.test.ts`

**Interfaces:**
- Consumes: render (Task 2); `HaClient`, `loadCredentials` (Task 3).
- Behavior source of truth: `packages/long1eu/lib/src/air/widgets/ac_status.dart`. Two-cell encoder layout: left cell = target temp + `now {current}°`, right cell = mode + fan. Mode accent colors and labels per `acColor`/`modeLabel`/`modeIcon`. OFF state dims to a low-alpha accent. Read the exact HVAC climate entity id and service calls from the `air/` data layer.

- [ ] **Step 1: Failing render tests** — `ac.test.ts`: `renderAc(settings)` for an ON `cool` state contains the target temp, `now …°`, mode label `COOL`, and the cool accent; an OFF state renders dimmed; `currentTemp == null` → `--`. 
- [ ] **Step 2: Run, verify FAIL. Step 3: Implement `renderAc` + `AcAction`** — subscribe to the climate entity, re-render on change; dial/press map to climate service calls (set temperature / toggle), mirroring the Flutter handlers. **Step 4: Pass.**
- [ ] **Step 5: PI** — `ui/ac.html` (glass style / any AC settings). **Step 6: Build + verify on device. Step 7: Commit** — `git commit -m "feat(ac): air-conditioner action via HA websocket"`.

---

## Notes for implementers

- Each action's `render*` function is **pure** (state → SVG data URI) so it is unit-tested without the SDK. The `*Action` class only wires SDK events to data + render.
- Reuse one `HaClient` instance across desk + AC (construct once, e.g. a module singleton keyed by credentials), mirroring the Flutter `ha` singleton — avoid two sockets.
- For dial rendering, set a custom feedback layout once (`setFeedbackLayout`) with a single full-bleed image item, then push `setImage`/`setFeedback` with the SVG data URI on each update.
- Keep Stream Deck push frequency modest (the device caps refresh ~10 Hz; the Flutter plugin learned this) — debounce rapid dial events before re-rendering.
