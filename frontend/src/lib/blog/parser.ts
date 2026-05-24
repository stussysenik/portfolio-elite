import matter from "gray-matter"
import type { BlogPost, PostFrontmatter, PostIndex } from "./types"

const WORDS_PER_MINUTE = 200

export function parsePost(raw: string, slug: string): BlogPost {
  const { data, content } = matter(raw)
  const fm = data as PostFrontmatter
  const wordCount = content.split(/\s+/).filter(Boolean).length
  const readingTime = Math.max(1, Math.ceil(wordCount / WORDS_PER_MINUTE))

  return {
    slug,
    title: fm.title || slug,
    date: fm.date || "",
    tags: fm.tags || [],
    excerpt: fm.excerpt || content.slice(0, 160).replace(/[#*\n]/g, " ").trim(),
    coverImage: fm.coverImage,
    content,
    readingTime,
  }
}

export function buildPostIndex(rawModules: Record<string, string>): PostIndex {
  const posts: BlogPost[] = []
  const tagCounts = new Map<string, number>()

  for (const [filepath, raw] of Object.entries(rawModules)) {
    const slug = filepath.split("/").pop()?.replace(/\.md$/, "") || filepath
    const post = parsePost(raw, slug)
    posts.push(post)
    for (const tag of post.tags) {
      tagCounts.set(tag, (tagCounts.get(tag) || 0) + 1)
    }
  }

  posts.sort((a, b) => (b.date || "").localeCompare(a.date || ""))

  return { posts, tags: tagCounts }
}

export function getReadingTime(content: string): number {
  const words = content.split(/\s+/).filter(Boolean).length
  return Math.max(1, Math.ceil(words / WORDS_PER_MINUTE))
}
