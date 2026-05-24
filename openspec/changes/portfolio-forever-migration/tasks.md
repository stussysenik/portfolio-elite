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
- [x] Create project structure: `composer.json`, `artisan`, `bootstrap/app.php`, `public/index.php`
- [x] Configure PostgreSQL connection in `config/database.php`
- [x] Configure CORS for Vite dev server (localhost:5173)

### Migrations (28 tables) — `database/migrations/`
- [x] Content (12): cv_profile, cv_entries, cv_sections, cv_languages, works_entries, academic_entries, talks_entries, blog_posts, gallery_items, minor_entries, lab_entries, hero_case_studies, likes_categories
- [x] Config (8): site_config, hero_config, terminal_config, os_config, process_config, gifts_config, themes, feature_flags
- [x] Meta (6): section_registry, pages, display_config, thumbnail_config, admin_history
- [x] Media (4): media_assets, photo_collections, github_projects, project_showcases

### API Routes (16 endpoints) — `routes/api.php`
- [x] Port all GET routes from Phoenix DataController to `Api\DataController`
- [x] Health check endpoint
- [x] Configure Sanctum for stateful API auth (ready for admin)

### Vite Proxy
- [x] Update Vite config to proxy /api → localhost:8000 (was :4000)
- [x] Update dev.sh to start Laravel instead of Phoenix

### Seeds
- [x] Port `priv/repo/seeds.exs` data to `DatabaseSeeder.php`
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
