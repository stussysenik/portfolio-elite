export interface PostFrontmatter {
  title: string
  date: string
  tags: string[]
  excerpt: string
  coverImage?: string
}

export interface BlogPost {
  slug: string
  title: string
  date: string
  tags: string[]
  excerpt: string
  coverImage?: string
  content: string
  readingTime: number
}

export interface PostIndex {
  posts: BlogPost[]
  tags: Map<string, number>
}
