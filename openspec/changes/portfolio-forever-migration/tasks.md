# Tasks: Portfolio Forever Migration

## Phase 1: Foundation (Week 1-2)

### Backend Skeleton
- [x] Initialize Phoenix project with `mix phx.new portfolio`
- [x] Configure Ecto with PostgreSQL (`config/dev.exs`, `config/prod.exs`)
- [x] Create database and run initial migration

### Ecto Schemas (28 tables)
- [x] `cv_profile` — single-document JSON-LD profile
- [x] `cv_entries` — work, education, award, publication, project entries
- [x] `cv_languages` — language proficiencies
- [x] `cv_sections` — CV section groupings
- [x] `works_entries` — portfolio project entries with preview metadata
- [x] `academic_entries` — academic paper re-implementations
- [x] `talks_entries` — talks and interviews
- [x] `blog_posts` — blog articles with HTML content
- [x] `gallery_items` — visual archive items
- [x] `minor_entries` — categorized minor lists
- [x] `lab_entries` — experimental projects
- [x] `hero_case_studies` — hero section case studies
- [x] `likes_categories` — curated likes with items array
- [x] `site_config` — site mode, nav config
- [x] `hero_config` — hero display controls
- [x] `process_config` — process phases
- [x] `gifts_config` — gifts/manifesto config
- [x] `os_config` — desktop OS simulation config
- [x] `terminal_config` — terminal emulator config
- [x] `feature_flags` — feature flag toggles
- [x] `themes` — theme definitions (built-in + custom)
- [x] `display_config` — per-section display settings
- [x] `thumbnail_config` — per-section thumbnail settings
- [x] `section_registry` — bento grid section registry
- [x] `pages` — composable page definitions
- [x] `admin_history` — change tracking audit trail
- [x] `media_assets` — media library
- [x] `project_showcases` — project deep-dives
- [x] `photo_collections` — photo collection sets
- [x] `github_projects` — GitHub-synced repos

### Seed Data
- [ ] Migrate all seed data from Convex to Elixir seeds (`priv/repo/seeds.exs`)
- [ ] Port `seed.ts`, `seedAll.ts`, `seedMedia.ts` content
- [ ] Implement `seedSync` equivalent for full database reset

### Inertia + Phoenix Web Layer
- [x] Install and configure `inertia_phoenix`
- [ ] Build Phoenix Application module + Router
- [ ] Create Phoenix controllers for each section route
- [ ] Build Inertia shared data provider (nav items, site config, feature flags)
- [ ] Connect frontend Svelte app to Inertia page responses
- [ ] Implement lazy data props for content-heavy pages

## Phase 2: Frontend Boundary

### Effect.ts Schemas
- [x] Define `LayoutAST` schema (Stack, Split, Grid, Overlay, Flow variants)
- [x] Define `PageData` schema per route
- [x] Define `ContentBlock` schema (text, media, code, table, list variants)
- [x] Define `NavigationState` schema (current page, scroll depth, transition)
- [x] Define `RuntimeConfig` schema (nav items, site config, feature flags)
- [ ] Write boundary tests for invalid/malformed payloads

### ReScript Bridge
- [x] Define `LayoutVariant.t` type (StackV | SplitV | GridV | OverlayV | FlowV)
- [x] Bridge file connects compiled ReScript → TypeScript
- [ ] Generate actual ReScript `.res` source files
- [ ] Write ReScript tests for all variant combinations

### CVA Configuration
- [x] Define component variants: `section`, `card`, `button`, `text`, `gridItem`
- [x] Map CVA variants to UnoCSS attribute records
- [x] Define `section` variant (hero, works, cv, terminal, os, process, gallery, blog, etc.)

### XState Machine
- [x] Define `navigationMachine` — states: idle | exiting | entering | error
- [x] Wire into Svelte store for reactive state
- [x] Implement DAG history tracking (last 10 pages)
- [ ] Implement View Transitions API integration (`document.startViewTransition`)
- [ ] Add `processMachine` for interactive process diagram state

### Bits UI Integration
- [ ] Install `bits-ui` package
- [ ] Create Bits UI wrapper components: `<Dialog>`, `<Accordion>`, `<Tabs>`
- [ ] Replace Gallery lightbox with Bits UI Dialog
- [ ] Replace Minor expandable with Bits UI Accordion
- [ ] Add keyboard navigation + ARIA to interactive sections

## Phase 3: Section Components

### Layout Primitives (Svelte 5 + UnoCSS Attributify)
- [x] `<Stack>` — vertical/horizontal stacking
- [x] `<Split>` — two-panel split with ratio
- [x] `<Grid>` — responsive grid with configurable columns
- [x] `<Overlay>` — absolute positioned overlays
- [x] `<Section>` — section wrapper with type/border variants

### Public Section Components
- [x] `<HeroSection>` — identity bloc, ASCII art, proof stage (shell)
- [x] `<WorksSection>` — project grid, case study cards, minimal list (shell)
- [x] `<CvSection>` — print-friendly resume (shell with hardcoded data)
- [x] `<AcademiaSection>` — paper re-implementations (shell)
- [x] `<BlogSection>` — post listing (shell)
- [ ] `<BlogPost>` — full article with KaTeX math, share links
- [x] `<GallerySection>` — category-filtered visual archive (shell)
- [ ] `<MediaSection>` — photo/video archive with lightbox
- [x] `<LabsSection>` — experiment cards (shell)
- [x] `<LikesSection>` — categorized lists grid (shell)
- [x] `<MinorSection>` — expandable list cards (shell)
- [x] `<TalksSection>` — two-column talks/interviews (shell)
- [x] `<GiftsSection>` — manifesto + contact (shell)
- [ ] `<ProcessSection>` — XState-driven interactive process diagram with SVG cycle **← FOCUS**
- [x] `<OsSection>` — desktop simulation (shell)
- [x] `<TerminalSection>` — interactive terminal with command execution
- [x] `<HireSection>` — hiring proof (shell)
- [x] `<ScratchpadSection>` — restored utility page (shell)

### Shared Components
- [x] `<PublicNav>` — sidebar navigation
- [x] Mobile dock (in BaseLayout)
- [ ] `<ThemeSwitcher>` — light/dark toggle
- [ ] `<FontSwitcher>` — monospace font toggle
- [ ] `<WipBanner>` — work-in-progress indicator
- [ ] `<SignalDonut>` — ASCII donut visualization
- [ ] `<MuxVideo>` — video player with preview

## Phase 4: Page Routes + Data Wiring

- [x] Client-side router in App.svelte (all routes mapped)
- [ ] Wire Inertia.js between Phoenix backend and Svelte frontend
- [ ] Replace hardcoded data with API-fetched data in all sections
- [ ] Implement data loading states (skeleton vs empty vs loaded)

## Phase 5: Polish & Validation

- [ ] Run full test suite
- [ ] Accessibility audit (keyboard nav, screen reader)
- [ ] Performance audit
- [ ] Responsive audit (mobile, tablet, desktop)
- [ ] `repro.sh` with green exit code
- [ ] Deploy to production
