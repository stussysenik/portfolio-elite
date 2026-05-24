# Tasks: Portfolio Forever Migration

## Phase 0: Content Pipeline (Current Session)

### Frontend Refactoring
- [x] Create `frontend/scripts/build-content.js` — remark/rehype pipeline to pre-render .md
  - gray-matter → frontmatter + body
  - remark-math + rehype-katex → render math to HTML
  - rehype-highlight → syntax highlight code blocks
  - remark-emoji → :rocket: → 🚀
  - Output: `.tmp/content.json` with all posts pre-rendered
- [x] Update `package.json` — add `content:build` script, wire into `build`
- [x] Simplify `Markdown.svelte` — 6 lines, `{@html html}` only
- [x] Rewire `BlogSection.svelte` — read from Eleventy output
- [x] Rewire `App.svelte` — blog route matching for /blog/:slug
- [x] Remove runtime deps from browser bundle: katex, highlight.js, gray-matter

### Node Dependencies to Add (dev only)
- [x] `remark-parse`, `remark-math`, `remark-frontmatter`, `remark-emoji`
- [x] `rehype-stringify`, `rehype-katex`, `rehype-highlight`, `unified`
- [x] `gray-matter` (build-time only)

### Node Dependencies to Remove
- [x] `katex` → moved to devDependencies (still needed for build-time)
- [x] `highlight.js` → moved to devDependencies (still needed for build-time)
- [x] `marked` → removed entirely
- [x] `gray-matter` → moved to dev dependencies

---

## Phase 1: Laravel Backend

### Scaffold
- [ ] Create Laravel project: `composer create-project laravel/laravel backend`
- [ ] Configure PostgreSQL connection
- [ ] Configure Vite + Laravel integration

### Models + Migrations (28 tables)
- [ ] Content models (12): CvProfile, CvEntry, CvSection, CvLanguage, WorksEntry, AcademicEntry, TalksEntry, BlogPost, GalleryItem, MinorEntry, LabEntry, HeroCaseStudy, LikesCategory
- [ ] Config models (8): SiteConfig, HeroConfig, TerminalConfig, OsConfig, ProcessConfig, GiftsConfig, Theme, FeatureFlag
- [ ] Meta models (6): SectionRegistry, Page, DisplayConfig, ThumbnailConfig, AdminHistory, CvSection
- [ ] Media models (4): MediaAsset, PhotoCollection, GithubProject, ProjectShowcase

### API Routes (18 endpoints)
- [ ] Port all GET routes from Phoenix DataController
- [ ] Add Inertia page responses (or keep pure JSON)
- [ ] Wire to frontend stores

### Seeds
- [ ] Port `priv/repo/seeds.exs` data to Laravel seeders
- [ ] Connection to Sanity for live content pull (optional)

---

## Phase 2: Admin Panel

- [ ] Install Laravel Nova or build custom admin
- [ ] Content editor for all 28 models
- [ ] .md file editor (writes to content/ directory)
- [ ] Media upload + management
- [ ] Contact form viewer
- [ ] Rebuild trigger webhook

---

## Phase 3: Polish

- [ ] Test suite (backend: PHPUnit/Pest, frontend: Vitest)
- [ ] Accessibility audit
- [ ] Performance audit
- [ ] repro.sh update for Laravel
- [ ] Deploy
