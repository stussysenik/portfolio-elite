# Portfolio Forever Migration — Specs

## Spec: Backend Ecto Schemas

### Requirement: All 28 data tables must have corresponding Ecto schemas

**Schema Naming Convention:** Snake_case table names, Elixir module names in PascalCase under `Portfolio.Content` / `Portfolio.Config` / `Portfolio.Meta` / `Portfolio.Media`.

**Validation:** Every schema must have:
- `timestamps()` for inserted_at/updated_at
- `@derive {Jason.Encoder, only: [...]}` for JSON serialization
- Appropriate `Ecto.Enum` for typed string fields (entry_type, status, etc.)

**Seed Data:** All existing Convex seed data must be replicable via `priv/repo/seeds.exs` in a single `mix run priv/repo/seeds.exs` execution.

---

## Spec: AST Layout Engine (ReScript)

### Requirement: Layout variants must resolve to valid UnoCSS attribute records at compile time

```rescript
type tachyonsAttrs = {
  flex?: string,
  p?: string,
  border?: string,
  bg?: string,
  text?: string,
  w?: string,
  h?: string,
  gap?: string,
}

type rec layoutNode = {
  variant: layoutVariant,
  children: array<layoutNode>,
  attrs: tachyonsAttrs, // computed at compile time
}
```

**Validation:** Every `layoutVariant` constructor must produce a valid UnoCSS attribute record. Invalid combinations must cause a compile-time error. Pattern matching must be exhaustive.

---

## Spec: UnoCSS + Tachyons Preset

### Requirement: UnoCSS must generate Tachyons-compatible atomic CSS with attributes mode

**Config:** `uno.config.ts` with `presetUno()`, `presetAttributify()`, `presetTachyons()`.

**Attribute syntax:** `<div flex="~ col" p="4" border="black">` instead of `<div class="flex flex-column pa3 ba b--black">`.

**Shortcuts:** Predefined UnoCSS shortcuts for sections (`section-hero`, `section-works`, `card-bw`, `text-mono`).

---

## Spec: Enhanced Process Section (XState-Driven Interactive Diagram)

### Requirement: The /process page must be an interactive state machine visualization, not a static display

**Features:**

1. **SVG Cycle Diagram** — Three-phase pipeline (IMAGINE → RE-THINK → SHIP) rendered as a circular SVG with animated flow arrows
2. **XState `processMachine`** — Manages view state: overview | step-detail | cycle-animation
3. **Click-to-expand** — Clicking a phase node opens a Bits UI Dialog with full step details
4. **Principle mapping** — Three principles (INPUTS, BOUNDARY, OUTPUTS) mapped to cycle positions with connecting lines
5. **Cycle animation** — Toggleable auto-play that animates the flow arrows through phases
6. **Phase counter** — Shows current iteration count, acts as a "breathing" indicator

**States:**
- `overview` — Full diagram visible, all phases shown
- `step-detail` — Dialog open for a specific step (via Bits UI Dialog)
- `cycle-animation` — Auto-cycling through phases every 3s

**Events:**
- `SELECT_STEP { index: number }` → opens detail dialog
- `DISMISS_STEP` → closes dialog, returns to overview
- `TOGGLE_CYCLE` → starts/stops auto-cycle animation
- `TICK` → advances cycle phase (fired by interval)

**Context:**
```
{
  activeStep: number | null,        // Currently expanded step (0-2)
  cyclePhase: number,               // Current highlighted phase (0-2)
  isAnimating: boolean,             // Whether auto-cycle is running
  iteration: number                 // Total cycle count
}
```

**Validation:** SVG must render without JS (static fallback). XState machine must be pure (no side effects in transitions). All interactions must work with keyboard alone.

---

## Spec: Bits UI Integration

### Requirement: Interactive components use Bits UI primitives for accessibility

**Replacements:**
- Gallery lightbox → `Dialog`
- Minor expandable lists → `Accordion`
- Admin tabs → `Tabs`
- Mobile nav → `Dialog` + `Drawer`
- Theme selector → `DropdownMenu`
- Admin confirmations → `AlertDialog`

**Validation:** All interactive components must pass keyboard navigation, screen reader, and focus management tests.

---

## Spec: Effect.ts Boundary Validation

### Requirement: All data crossing the Phoenix→Frontend boundary must pass Effect.ts schema validation

**Schemas required:**
- `PageData` — page metadata + content + layout AST
- `LayoutAST` — the validated layout tree
- `ContentBlock` — text, media, code, table, list content variants
- `NavigationState` — current page, position, transition state
- `RuntimeConfig` — site config, nav items, feature flags

**Validation:** Invalid payloads must produce typed errors (`Effect.Either<ValidationError, T>`), never crash the renderer.

---

## Spec: XState Navigation Machine

### Requirement: Page navigation must be explicit state transitions with View Transitions API integration

**States:**
- `idle` — page rendered, no transition active
- `exiting` — old page animating out (300ms)
- `entering` — new page animating in (100ms)
- `error` — navigation failed, show error state

**Transitions:**
- `NAVIGATE` from idle → exiting (captures current position)
- Auto-transition exiting → entering after 300ms
- Auto-transition entering → idle after 100ms
- `NAVIGATION_ERROR` from any → error
- `RETRY` from error → idle

**Context:** `{ currentPage: string, previousPage: string | null, scrollPosition: number, direction: "forward" | "back" }`

---

## Spec: Section Components

### Requirement: All 17 section components must render with UnoCSS attributify syntax only

**No CSS modules, no scoped styles, no vanilla-extract.** Only UnoCSS attributify attributes and CVA-generated class strings.

**Each section must:**
1. Accept `data` prop (typed by Effect.ts schema)
2. Dispatch intents (not mutate state directly)
3. Be wrapped in the appropriate layout primitive (`<Stack>`, `<Split>`, `<Grid>`, `<Section>`)
4. Use `section` CVA variant for top-level styling
5. Use Bits UI primitives for interactive components (dialogs, accordions, tabs)

**Fallback:** Every section must render gracefully with empty/null data — no white screens.

### Svelte 5 Runes Convention
- `$props()` for component inputs (replaces `export let`)
- `$state()` for local reactive state
- `$derived()` for computed values
- `$effect()` for side effects
- `{#snippet}` for slot content
- No `$:` reactive statements (Svelte 4 legacy)

---

## Spec: Admin Panel

### Requirement: Admin must support CRUD for all content types via Phoenix controllers

**Routes:** `/admin`, `/admin/content`, `/admin/media`, `/admin/system`

**Features:**
- Inline editing for all content fields
- Drag-to-reorder for ordered collections
- Visibility toggles for all visible/hidden content
- Change tracking via admin_history table
- Preview iframes for public routes

---

## Spec: Deleted Page Restoration

### Requirement: The scratchpad page must be restored

**Features:**
- Magic 8-ball (random answer from predefined list)
- Dice roll (d4, d6, d8, d10, d12, d20)
- Coin flip (heads/tails with animation)
- Word counter (paste text → word/character/line count)
- All persisted to localStorage
- Pure Tachyons styling, no external CSS

---

## Spec: repro.sh Validation

### Requirement: Single command must build, seed, and verify the entire system

```bash
#!/bin/bash
set -e
# 1. Build backend
cd backend && mix deps.get && mix compile --warnings-as-errors
# 2. Setup database
mix ecto.create && mix ecto.migrate && mix run priv/repo/seeds.exs
# 3. Run backend tests
mix test
# 4. Build frontend
cd ../frontend && npm install && npm run build
# 5. Verify build output
test -f build/index.html && echo "BUILD OK" || exit 1
# 6. Run frontend tests
npm test
echo "ALL CHECKS PASSED"
```
