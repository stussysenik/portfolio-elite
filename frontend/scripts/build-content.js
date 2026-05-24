import { readFileSync, writeFileSync, existsSync, mkdirSync, readdirSync, statSync } from "fs"
import { resolve, dirname } from "path"
import { fileURLToPath } from "url"
import { unified } from "unified"
import remarkParse from "remark-parse"
import remarkFrontmatter from "remark-frontmatter"
import remarkMath from "remark-math"
import remarkEmoji from "remark-emoji"
import remarkRehype from "remark-rehype"
import rehypeKatex from "rehype-katex"
import rehypeHighlight from "rehype-highlight"
import rehypeStringify from "rehype-stringify"
import matter from "gray-matter"

const __dirname = dirname(fileURLToPath(import.meta.url))
const ROOT = resolve(__dirname, "..")
const CONTENT_DIR = resolve(ROOT, "src/content")
const OUTPUT_DIR = resolve(ROOT, ".tmp")

const processor = unified()
  .use(remarkParse)
  .use(remarkFrontmatter)
  .use(remarkMath)
  .use(remarkEmoji)
  .use(remarkRehype, { allowDangerousHtml: true })
  .use(rehypeKatex)
  .use(rehypeHighlight)
  .use(rehypeStringify, { allowDangerousHtml: true })

function getSlug(filePath) {
  return filePath.replace(/\.md$/, "").split("/").pop()
}

function getReadingTime(text) {
  const words = text.split(/\s+/).filter(Boolean).length
  return Math.max(1, Math.ceil(words / 200))
}

async function renderMd(filePath) {
  const raw = readFileSync(filePath, "utf-8")
  const { data, content } = matter(raw)
  const slug = getSlug(filePath)
  const html = String(await processor.process(content))
  return { slug, data, content, html }
}

async function build() {
  const posts = []

  const postsDir = resolve(CONTENT_DIR, "posts")
  if (existsSync(postsDir)) {
    const files = readdirSync(postsDir).filter((f) => f.endsWith(".md"))
    for (const file of files) {
      const { slug, data, content, html } = await renderMd(resolve(postsDir, file))
      posts.push({
        slug,
        title: data.title || slug,
        date: data.date || "",
        tags: data.tags || [],
        excerpt:
          data.excerpt ||
          content.slice(0, 160).replace(/[#*\n]/g, " ").trim(),
        html,
        readingTime: getReadingTime(content),
      })
    }
  }

  posts.sort((a, b) => String(b.date || "").localeCompare(String(a.date || "")))

  const pages = {}
  const pagesDir = resolve(CONTENT_DIR, "pages")
  if (existsSync(pagesDir)) {
    const files = readdirSync(pagesDir).filter((f) => f.endsWith(".md"))
    for (const file of files) {
      const filePath = resolve(pagesDir, file)
      if (statSync(filePath).isFile()) {
        const { slug, data, html } = await renderMd(filePath)
        pages[slug] = { ...data, html }
      }
    }
  }

  if (existsSync(CONTENT_DIR)) {
    const files = readdirSync(CONTENT_DIR).filter((f) => f.endsWith(".md"))
    for (const file of files) {
      const filePath = resolve(CONTENT_DIR, file)
      if (statSync(filePath).isFile()) {
        const { slug, data, html } = await renderMd(filePath)
        pages[slug] = { ...data, html }
      }
    }
  }

  if (!existsSync(OUTPUT_DIR)) {
    mkdirSync(OUTPUT_DIR, { recursive: true })
  }

  const output = { posts, pages }
  writeFileSync(
    resolve(OUTPUT_DIR, "content.json"),
    JSON.stringify(output, null, 2),
    "utf-8",
  )

  console.log(
    `✅ Built ${posts.length} posts, ${Object.keys(pages).length} pages → .tmp/content.json`,
  )
}

build().catch((err) => {
  console.error("❌ Content build failed:", err)
  process.exit(1)
})
