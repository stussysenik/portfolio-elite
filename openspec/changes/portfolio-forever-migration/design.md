# Design: Portfolio Forever — Full System Architecture

**Status:** `proposed`
**Date:** 2026-05-25

## Confirmed Stack

```
Content Authoring:  .md files (blog, about, static pages)
Build Pipeline:     Eleventy → pre-rendered HTML + JSON
Frontend:           Vite + Svelte 5 (runes) + UnoCSS + XState + Effect.ts + ReScript
Backend:            Laravel (admin, API, auth, dynamic content)
CSS:                UnoCSS (ivory/ink/accent editorial palette)
State:              XState (navigationMachine, processMachine)
Validation:         Effect.ts / Schema (boundary validation)
Layout Logic:       ReScript → AST → UnoCSS class strings
Components:         Bits UI (dialog, accordion, tabs) + CVA (section, card, button)
DB:                 PostgreSQL (28 tables)
Design:             Editorial minimal — warm ivory, ink text, terracotta accent
```

## Architecture Diagram

```
┌──────────────────────────────────────────────────────────────────────┐
│ CONTENT SOURCES                                                      │
│                                                                      │
│  content/posts/*.md     content/pages/*.md      Laravel DB          │
│  (blog posts)           (about, process, etc.)  (works, gallery,   │
│                                                  CV, contacts,      │
│   frontmatter: title, date, tags, excerpt       admin data)         │
│   body: KaTeX + code + :emoji: + prose                               │
│                                                                      │
└────────┬─────────────────────┬──────────────────────┬───────────────┘
         │                     │                      │
         ▼                     │                      │
┌──────────────────┐           │                      │
│ Eleventy          │           │                      │
│ (build-time)      │           │                      │
│                   │           │                      │
│ gray-matter       │           │                      │
│ → YAML frontmatter│           │                      │
│ → body            │           │                      │
│                   │           │                      │
│ remark-math       │           │                      │
│ rehype-katex      │           │                      │
│ → $$, $ rendered  │           │                      │
│ to HTML/SVG       │           │                      │
│                   │           │                      │
│ rehype-highlight   │           │                      │
│ → code blocks     │           │                      │
│ highlighted       │           │                      │
│                   │           │                      │
│ remark-emoji      │           │                      │
│ → :rocket: → 🚀   │           │                      │
│                   │           │                      │
└────────┬──────────┘           │                      │
         │                      │                      │
         ▼                      ▼                      ▼
┌──────────────────────────────────────────────────────────────────────┐
│ VITE BUILD                                                          │
│                                                                      │
│  content.json (pre-rendered HTML + metadata) ← Eleventy output       │
│  Laravel API client types ← from DB schemas                          │
│  Svelte 5 components ← interactive widgets                           │
│  UnoCSS ← atomic CSS generation                                      │
│  ReScript ← compiled AST layout classes                              │
│                                                                      │
│  Output: dist/ (static files)                                        │
└──────────────────────────────────────────────────────────────────────┘
         │
         ▼
┌──────────────────────────────────────────────────────────────────────┐
│ RUNTIME                                                              │
│                                                                      │
│  Static HTML pages (blog, about) — instant, no JS needed             │
│  Svelte SPA (works, gallery, CV, terminal, OS, process) — hydrates  │
│  Laravel API at /api/* — dynamic data                                │
│  Laravel admin at /admin/* — content management                      │
│                                                                      │
│  Markdown.svelte = 6 lines: {@html post.html}                        │
│  Zero runtime markdown deps (no KaTeX, hljs, marked in browser)      │
└──────────────────────────────────────────────────────────────────────┘
```

## Data Flow

### Content pages (blog, about, process, gifts)
```
Write .md → commit → build:
  1. Eleventy reads .md → pre-renders KaTeX/code/emoji to HTML
  2. Outputs content.json with { slug, html, frontmatter }
  3. Vite bundles content.json as static data
  4. Svelte: {@html post.html} — instant render

Read: .md files are the source of truth
Edit: Edit .md file directly, rebuild
```

### Dynamic pages (works, gallery, CV, terminal, OS)
```
Laravel DB → API endpoint → Svelte fetch → render

Read: Laravel serves JSON via API
Edit: Laravel admin panel CRUD
```

### Hybrid pages (blog with Sanity/Laravel fallback)
```
Build time:  Eleventy fetches from Laravel API → pre-renders
Runtime:     Svelte falls back to live API if content not in build
```

## Content Pipeline Detail

```
content/
├── posts/
│   ├── on-design-engineering.md    ← YAML frontmatter + prose
│   └── boring-technology.md
├── pages/
│   └── about.md
└── _eleventy/
    └── build.js                    ← remark/rehype pipeline

Scripts:
  "content:build" → runs build.js → outputs .tmp/content.json
  "build"         → content:build → rescript build → vite build

Generated:
  .tmp/content.json                  ← all posts pre-rendered
  .tmp/pages/{slug}.html             ← individual page HTML (optional)
```

## Laravel Integration Points

```
Laravel serves:
  /api/*              — JSON endpoints (works, gallery, CV, nav, config)
  /admin/*            — Admin panel (Nova or custom)
  /api/contact        — Contact form handler
  /api/rebuild        — Webhook: triggers Eleventy rebuild

Frontend serves:
  /                   — Svelte SPA entry
  /blog/*             — Pre-rendered static content
  Everything else     — Svelte SPA with API data

Dev workflow:
  Laravel on :8000, Vite on :5173, proxy /api → :8000

Prod:
  Laravel serves frontend/dist/ as static files
  nginx or Forge handles routing
```

## Design System (Current — Already Implemented)

See `.impeccable.md` for the full design context.

```
Palette:  ivory oklch(0.985), paper oklch(0.97), ink oklch(0.12),
          accent oklch(0.52 0.18 22), muted oklch(0.65)
Fonts:    Bricolage Grotesque (display), Satoshi (body), JetBrains Mono (mono)
Style:    Editorial minimal — borders, no shadows, breathing space
```

## Color Coding (this session's decisions)

```
🟢 Done (frontend shell implemented):
  - Svelte 5 + Vite + UnoCSS setup
  - XState navigation + process machines
  - Effect.ts schemas
  - ReScript bridge + CVA
  - Bits UI components
  - All section shells + layout primitives
  - Blog posts as .md with frontmatter (just written)

🟡 In-progress (this session):
  - Markdown pipeline (currently runtime, needs Eleventy build-time)
  - BlogSection with tag filtering + single post routing (written, needs rewire)

🔴 Not started (decision needed):
  - Laravel backend (replacing Elixir Phoenix)
  - Content pipeline (Eleventy build script)
  - Admin panel
  - Contact form / dynamic endpoints
```

## Implementation Order

### Phase 0 — Content Pipeline (this session)
1. `scripts/build-content.js` — Eleventy build step
2. Simplify Markdown.svelte to `{@html}`
3. Wire BlogSection to use pre-rendered content
4. Remove runtime deps (katex, hljs, gray-matter from browser)

### Phase 1 — Backend Replacement
1. `composer create-project laravel` — new Laravel project
2. Port 28 Ecto schemas → Laravel models + migrations
3. Port seed data
4. Port API endpoints (18 routes)
5. Wire Vite proxy → Laravel

### Phase 2 — Admin
1. Nova or custom admin panel
2. Content editor for .md files
3. Media manager

### Phase 3 — Polish
1. Tests
2. Accessibility audit
3. Deploy
4. repro.sh update to include Laravel

## Git Strategy

All commits local. Phase-driven:
```
commit 1: "content pipeline — Eleventy pre-rendering + simplified Markdown"
commit 2: "blog section wired to pre-rendered content"
commit 3: "runtime deps removed from browser bundle"
commit 4: "laravel backend scaffold"
commit 5: ...
```
