# Design: Portfolio Forever Migration (v3 — UnoCSS Tachyons Attributify + Bits UI)

## Confirmed Stack

```
Style Dictionary (design/tokens.json)
    │
    ▼
UnoCSS Tachyons Preset (attributify mode)
    │
    ▼
<div flex="~ col" p="4" border="b black" text="mono">

  Component Model:     Svelte 5 (runes mode: $props, $state, $derived, $effect)
  State Machines:      XState 5 (navigationMachine, processMachine)
  Boundary Validation: Effect/Schema (typed schemas → Either<ParseError, T>)
  Styling:             UnoCSS + presetTachyons + presetAttributify (zero CSS files)
  Components:          Bits UI (headless accessible primitives) for interactive UI
  Layout Logic:        ReScript → compiled to JS → bridge.ts
  Backend:             Phoenix + Inertia.js + Ecto + PostgreSQL
  Sim:                 Terminal (command execution), OS (window manager)
```

## Token Source: Style Dictionary

Single `design/tokens.json` drives the UnoCSS theme:

```json
{
  "spacing": { "xs": "0.25rem", "sm": "0.5rem", "md": "1rem", "lg": "2rem", "xl": "4rem", "xxl": "8rem" },
  "colors": { "black": "#000000", "white": "#FFFFFF", "transparent": "transparent" },
  "borders": { "width": "0.125rem", "style": "solid", "radius": "0" },
  "typography": { "fontFamily": "'JetBrains Mono', monospace", "scale": { "xs": "0.75rem", "sm": "0.875rem", "body": "1rem", "lg": "1.25rem", "xl": "1.5rem", "display": "2rem", "hero": "3rem" } }
}
```

## UnoCSS Config (attributes mode + Tachyons preset)

```typescript
// uno.config.ts
import { defineConfig, presetUno, presetAttributify } from 'unocss'
import presetTachyons from '@unocss/preset-tachyons'

export default defineConfig({
  presets: [
    presetUno(),
    presetAttributify({ strict: true }),
    presetTachyons(),
  ],
  theme: {
    colors: { black: '#000', white: '#FFF' },
    fontFamily: { mono: 'JetBrains Mono, monospace' },
  },
  shortcuts: [
    ['section-hero', 'pv-6 lg:pv-7 border-b border-black'],
    ['section-works', 'pv-4 border-t border-black'],
    ['card-bw', 'border border-black rounded-0 p-3'],
  ],
})
```

### Why attributify mode?
- `<div flex="~ col" p="4" border="b black">` is more readable than `<div class="flex flex-column pa3 bb b--black">`
- Zero CSS files — styles live inline on elements
- Tachyons preset provides the complete tachyons utility vocabulary
- No runtime theme calculation — all styles resolved at build time

## CVA (Class Variance Authority)

Maps semantic variant configs → UnoCSS attribute records. Used for:
- `section({ type: "hero", border: "bottom" })` → `"pv6 pv7-ns bb b--black"`
- `card({ intent: "inverted", size: "lg" })` → `"bg-black white pa4"`
- `button({ intent: "primary", size: "md" })` → `"bg-black white pa2 ph3 f6 fw6"`

## Bits UI Integration

Replace custom interactive components with Bits UI primitives for accessibility:

| Component | Bits UI Primitive | Notes |
|-----------|-------------------|-------|
| Gallery lightbox | `Dialog.Root` | Accessible modal with focus trap |
| Minor expandable lists | `Accordion.Root` | Keyboard-navigable expand/collapse |
| Process step detail | `Dialog.Root` | Step detail popups |
| Admin tabs | `Tabs.Root` | Full keyboard nav, ARIA compliant |
| Mobile nav drawer | `Dialog.Root` | Touch-friendly slide-in |
| Theme dropdown | `DropdownMenu` | Accessible dropdown |
| Confirm dialogs | `AlertDialog.Root` | For destructive admin actions |

Bits UI components are **unstyled by default** — they provide accessibility + behavior, while UnoCSS attributes handle all styling. This is the ideal separation of concerns.

## ReScript Layout AST → UnoCSS

ReScript compiles layout variants to UnoCSS attribute records at build time:

```rescript
type tachyonsAttrs = {
  flex?: string,
  p?: string,
  border?: string,
  bg?: string,
  text?: string,
}

let stackToAttrs = (d: direction, s: spacing): tachyonsAttrs =>
  switch d {
  | Vertical => {flex: "~ col", p: spacingToValue(s)}
  | Horizontal => {flex: "~", p: spacingToValue(s)}
  }

let sectionToAttrs = (st: sectionType): tachyonsAttrs =>
  switch st {
  | Hero => {p: "y-6", border: "b black"}
  | Terminal => {bg: "black", text: "white", p: "0"}
  | CV => {p: "y-4", border: "t black b black"}
  }
```

## Process Section Design (v2 — XState-Driven Interactive Diagram)

The process section is elevated from a static display to an interactive state machine visualization:

```
State Machine: processMachine
├── States: overview | step-detail | principles | animate
├── Events: SELECT_STEP | TOGGLE_PRINCIPLE | CYCLE_PLAY
└── Context: { activeStep: number, expandedStep: number | null, cyclePhase: number }
```

The SVG cycle diagram shows the 3-phase pipeline (IMAGINE → RE-THINK → SHIP) with:
- Animated flow arrows between phases
- Click-to-expand step detail cards via Bits UI Dialog
- Principle cards mapped to cycle positions
- Auto-play cycle animation (toggleable)
