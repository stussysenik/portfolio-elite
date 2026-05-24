/// <reference types="svelte" />
/// <reference types="vite/client" />
/// <reference types="unocss/vite" />

declare module "*.md?raw" {
  const content: string
  export default content
}

declare module "*.tmp/content.json" {
  interface ContentPost {
    slug: string
    title: string
    date: string
    tags: string[]
    excerpt: string
    html: string
    readingTime: number
  }

  interface ContentData {
    posts: ContentPost[]
    pages: Record<string, { title?: string; html: string }>
  }

  const data: ContentData
  export default data
}


declare namespace App {
  // interface Locals {}
  // interface Platform {}
  // interface Session {}
}
