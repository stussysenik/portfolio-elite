# Spec: Content Pipeline (Eleventy Build-Time Pre-Rendering)

**Part of:** `portfolio-forever-migration` — see `design.md` for full system architecture

## Problem

Current blog content flow is backwards:
```
.md → browser → gray-matter → marked → katex → hljs → @html
                  ^ all runtime — 650KB JS bundle, every visitor pays
```

## Principle

**All content rendering happens at build time.** The browser receives pre-rendered HTML. Zero JS cost for content display. Markdown.svelte becomes 6 lines.

## Architecture

### Source Files

```
frontend/content/
├── posts/
│   ├── on-design-engineering.md
│   └── boring-technology.md
└── pages/
    └── about.md
```

Each `.md` file has YAML frontmatter:
```yaml
---
title: On Design Engineering
date: 2026-05-15
tags: [design-engineering, philosophy]
excerpt: A discipline that doesn't quite exist yet...
---
```

### Build Script

`frontend/scripts/build-content.js` — runs before Vite build:

```js
// Simplified pseudocode:
import { read } from "to-vfile"
import { unified } from "unified"
import remarkParse from "remark-parse"
import remarkFrontmatter from "remark-frontmatter"
import remarkMath from "remark-math"
import remarkEmoji from "remark-emoji"
import rehypeKatex from "rehype-katex"
import rehypeHighlight from "rehype-highlight"
import rehypeStringify from "rehype-stringify"
import matter from "gray-matter"

// For each .md file:
// 1. Read with gray-matter → { data, content }
// 2. Run through unified pipeline → pre-rendered HTML
// 3. Output to .tmp/content.json
```

### Output

`.tmp/content.json`:
```json
{
  "posts": [
    {
      "slug": "on-design-engineering",
      "title": "On Design Engineering",
      "date": "2026-05-15",
      "tags": ["design-engineering", "philosophy"],
      "excerpt": "...",
      "html": "<h2>On Design Engineering</h2>\n<p>...</p>",
      "readingTime": 4
    }
  ],
  "pages": {
    "about": { "html": "<h2>We are Stüssy Senik</h2>..." }
  }
}
```

### Frontend Consumption

```svelte
<!-- Markdown.svelte — 6 lines -->
<script lang="ts">
  let { html, class = "" }: Props = $props()
</script>
<div class={class}>{@html html}</div>
```

```svelte
<!-- BlogSection.svelte uses content.json directly -->
<script lang="ts">
  import content from "../../../.tmp/content.json"
  // content.posts → all pre-rendered blog posts
</script>
```

### What Gets Removed from Browser Bundle

| Package | Role | Size |
|---------|------|------|
| `katex` + fonts | Math rendering | ~400KB |
| `highlight.js` | Code highlighting | ~200KB |
| `gray-matter` | Frontmatter parsing | ~30KB |
| `marked` | Markdown → HTML | ~20KB |
| **Total savings** | | **~650KB** |

These move to devDependencies (or are replaced by the remark/rehype pipeline).

### Dev Dependencies to Add

```json
{
  "devDependencies": {
    "remark-parse": "^11.0.0",
    "remark-frontmatter": "^5.0.0",
    "remark-math": "^6.0.0",
    "remark-emoji": "^5.0.0",
    "rehype-katex": "^7.0.0",
    "rehype-highlight": "^7.0.0",
    "rehype-stringify": "^10.0.0",
    "unified": "^11.0.0",
    "gray-matter": "^4.0.0",
    "katex": "^0.16.0",
    "highlight.js": "^11.0.0"
  }
}
```

### Scripts in package.json

```json
{
  "scripts": {
    "content:build": "node scripts/build-content.js",
    "dev": "npm run content:build && vite",
    "build": "npm run content:build && rescript build && vite build"
  }
}
```

### Build Order

```
1. npm run content:build   →  outputs .tmp/content.json
2. rescript build           →  compiles ReScript AST → JS
3. vite build               →  bundles everything → dist/

content:build runs first because Vite imports .tmp/content.json
```

### Edge Cases

**No .md files exist**: content.json contains empty arrays. Blog shows "No posts yet."

**Large .md files**: No issue — pre-rendering happens once at build time.

**KaTeX error in .md**: Build fails with error message showing which file + line. KaTeX errors are build-time only.

**Component shortcodes**: Not supported yet (future). For now, all content is pure markdown.
