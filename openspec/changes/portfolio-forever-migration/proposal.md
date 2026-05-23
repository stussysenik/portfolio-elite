# Proposal: Portfolio Forever Migration to Elite Artisan Stack

**Change ID:** `portfolio-forever-migration`
**Status:** `proposed`
**Author:** Stussy Senik
**Date:** 2026-05-23

## Summary

Migrate the complete `stussysenik/portfolio-forever` portfolio site (~27 routes, 14 sections, 28 data tables, admin panel) from Astro + Svelte + Convex + Sanity to a new elite artisan-grade stack: **Elixir Phoenix (backend)** → **Effect.ts (boundary)** → **ReScript (AST logic)** → **XState (navigation)** → **Svelte + Tachyons + CVA (rendering)**. Adopt a Cargo Black & White brutalist aesthetic using Tachyons atomic CSS.

## Motivation

1. **Data as DAG**: Treat the site's information architecture as a Directed Acyclic Graph where layout views are computable data, not mutable global styles
2. **Zero-runtime type safety**: Effect.ts validates AST layout data at the client boundary before rendering
3. **Explicit state machines**: XState manages navigation and view transitions as finite state machines
4. **Immutable styling**: Tachyons enforces functional, zero-bloat CSS — no runtime theme calculation
5. **Pure functional backend**: Elixir handles recursive tree transformations natively, piping layout AST via Inertia.js with zero structural impedance

## Pages to Migrate (27 routes)

### Public Pages (23)
| Route | Page | Content Source | Priority |
|-------|------|----------------|----------|
| `/` | Homepage | Convex runtime + 4 blog posts | P0 |
| `/academia` | Re:mix Research | Convex academia entries | P1 |
| `/blog` | Blog Index | Sanity posts (12) | P1 |
| `/blog/:slug` | Blog Post | Sanity single post | P1 |
| `/cv` | CV/Resume | Static + Sanity profile | P0 |
| `/embed/:slug` | Embed | Convex works | P2 |
| `/gallery` | Gallery | Convex gallery items | P1 |
| `/gifts` | Gifts | Convex gifts config | P2 |
| `/hire` | Hire Page | Convex runtime + tracker | P0 |
| `/labs` | Labs | Convex lab entries | P1 |
| `/likes` | Likes | Convex likes categories | P2 |
| `/media` | Media | Convex gallery items | P1 |
| `/minor` | Minor Lists | Convex minor entries | P2 |
| `/os` | OS Mode | Convex os config | P1 |
| `/photos` | Photos Index | Convex photo collections | P1 |
| `/photos/:slug` | Photo Collection | Convex single collection | P1 |
| `/process` | Process | Static process data | P1 |
| `/talks` | Talks | Convex talks entries | P1 |
| `/terminal` | Terminal | Convex terminal config | P1 |
| `/videos` | Videos | Convex media assets (video) | P1 |
| `/works` | Works Index | Convex works entries | P0 |
| `/works/:slug` | Project Showcase | Convex project showcases | P1 |
| `/works/typewriter` | Typewriter Case Study | Convex works single | P1 |

### Admin Pages (4)
| Route | Page | Priority |
|-------|------|----------|
| `/admin` | Admin Dashboard | P2 |
| `/admin/content` | Content Editor | P2 |
| `/admin/media` | Media Manager | P2 |
| `/admin/system` | System Config | P2 |

### Restored Pages (from deleted history)
| Route | Page | Reason |
|-------|------|--------|
| `/scratchpad` | Scratchpad Utilities | Was deleted during Astro migration; restore as minimal tachyons utility page |

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                   Phoenix Backend (Elixir)                       │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌───────────────┐  │
│  │ Ecto     │  │ AST      │  │ Inertia  │  │ Content Seeds │  │
│  │ Schemas  │  │ Builder  │  │ Responder│  │ (28 tables)   │  │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘  └───────────────┘  │
│       │              │             │                             │
│       └──────────────┴──────┬──────┘                             │
│                             │ Inertia JSON                       │
└─────────────────────────────┼───────────────────────────────────┘
                              │
┌─────────────────────────────┼───────────────────────────────────┐
│                   Frontend Boundary                              │
│                             ▼                                    │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │              Effect.ts Schema Validation                   │   │
│  │  Validates AST layout, content, nav state at boundary     │   │
│  └──────────────────────┬───────────────────────────────────┘   │
│                         │ Typed data                             │
│  ┌──────────────────────┴───────────────────────────────────┐   │
│  │              ReScript Pattern Matching                     │   │
│  │  Compiles layout variants → Tachyons class strings        │   │
│  └──────────────────────┬───────────────────────────────────┘   │
│                         │ Layout strings                          │
│  ┌──────────────────────┴───────────────────────────────────┐   │
│  │              CVA (Class Variance Authority)                │   │
│  │  Maps variant configs → composed Tachyons classes         │   │
│  └──────────────────────┬───────────────────────────────────┘   │
│                         │ Composed classes                        │
│  ┌──────────────────────┴───────────────────────────────────┐   │
│  │              XState Machine                                 │   │
│  │  DAG navigation, history, view transitions                │   │
│  └──────────────────────┬───────────────────────────────────┘   │
│                         │ Current state                           │
│  ┌──────────────────────┴───────────────────────────────────┐   │
│  │         Svelte + Tachyons Rendering                        │   │
│  │  Pure views: UI = f(state), zero mutable styles           │   │
│  └──────────────────────────────────────────────────────────┘   │
└──────────────────────────────────────────────────────────────────┘
```

## Data Model Migration

28 Convex tables → 28 Ecto schemas in Elixir:

**Content Tables:** cv_entries, cv_languages, cv_profile, cv_sections, works_entries, academic_entries, talks_entries, blog_posts, gallery_items, minor_entries, lab_entries, hero_case_studies, likes_categories

**Config Tables:** site_config, hero_config, process_config, gifts_config, os_config, terminal_config, feature_flags, themes, display_config, thumbnail_config

**Meta Tables:** section_registry, pages, admin_history

**Media Tables:** media_assets, project_showcases, photo_collections, github_projects

## Design System: Cargo Black & White

Using Tachyons atomic CSS as the immutable design canvas:

- **Palette**: Pure black (#000), pure white (#FFF), transparent
- **Borders**: `ba bw1 b--black` (1px black borders on everything)
- **Spacing**: Tachyons scale (0.25rem increments) — `pa3`, `pv4`, `ph5`
- **Typography**: Single monospace font, `f5 f4-ns fw4`, `lh-copy`
- **Grid**: `fl w-100 w-50-ns w-25-l` responsive columns
- **No gradients, no shadows, no color**: Absolute minimal brutalist

## Success Criteria

1. All 27 routes render and are navigable
2. All 28 data tables seeded and queryable
3. XState machine handles DAG navigation with view transitions
4. Effect.ts validates all boundary data
5. ReScript-generated Tachyons classes compile without errors
6. Scratchpad page restored from deleted history
7. `repro.sh` exits 0 with full build + test suite
