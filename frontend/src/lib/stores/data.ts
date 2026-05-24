// Data store — fetches from Phoenix API and transforms for component props
import { writable } from "svelte/store"
import { api, type WorksEntry, type LabEntry } from "$lib/api/client"

// ── Generic fetch helper ──

function createAsyncStore<T>(fetcher: () => Promise<T>, fallback: T) {
  const store = writable<{ data: T; loading: boolean; error: string | null }>({
    data: fallback,
    loading: true,
    error: null,
  })

  fetcher()
    .then((data) => store.set({ data, loading: false, error: null }))
    .catch((err) => store.set({ data: fallback, loading: false, error: String(err) }))

  return store
}

// ── Transform helpers ──

function mapWorkToEntry(w: WorksEntry) {
  return {
    id: String(w.id),
    title: w.title,
    url: w.url,
    category: w.category,
    description: w.description,
    year: w.year,
    tools: w.tools || [],
    preview: undefined,
    previewMode: "static" as const,
  }
}

function mapLabToEntry(l: LabEntry) {
  return {
    title: l.title,
    slug: l.slug,
    description: l.description,
    status: l.status as "stable" | "beta" | "experimental" | "archived",
    date: l.date,
    tags: l.tags || [],
    memoryBudget: l.memory_budget,
    entryPoint: l.entry_point,
  }
}

// ── Store exports ──

export const heroStore = createAsyncStore(async () => {
  const { config, profile } = await api.hero()
  return {
    name: profile?.name || "Stüssy Senik",
    tagline: profile?.job_title || "We design brand identities, communication systems, and digital experiences for culture-defining companies.",
    bio: profile?.summary || "An independent brands and design communication agency based in New York City. We partner with visionary founders, cultural institutions, and technology companies to create identities that endure and experiences that resonate.",
    location: profile?.location || "New York City",
    available: profile?.available ?? true,
    socialLinks: (profile?.same_as || []).map((s: { label: string; url: string }) => ({
      label: s.label,
      url: s.url,
    })),
    showDonut: config?.show_ascii_donut ?? false,
    showWave: config?.show_ascii_wave ?? false,
  }
}, {
  name: "Stüssy Senik",
  tagline: "We design brand identities, communication systems, and digital experiences for culture-defining companies.",
  bio: "An independent brands and design communication agency based in New York City. We partner with visionary founders, cultural institutions, and technology companies to create identities that endure and experiences that resonate.",
  location: "New York City",
  available: true,
  socialLinks: [
    { label: "GitHub", url: "https://github.com/stussysenik" },
    { label: "LinkedIn", url: "https://linkedin.com/in/stussysenik" },
    { label: "Email", url: "mailto:hello@stussysenik.com" },
  ],
  showDonut: false,
  showWave: false,
})

export const worksStore = createAsyncStore(async () => {
  const { works } = await api.works()
  return works.map(mapWorkToEntry)
}, [] as ReturnType<typeof mapWorkToEntry>[])

export const featuredWorksStore = createAsyncStore(async () => {
  const { works } = await api.works()
  return works.filter((w) => w.featured).map(mapWorkToEntry)
}, [] as ReturnType<typeof mapWorkToEntry>[])

export const cvStore = createAsyncStore(async () => {
  const data = await api.cv()
  return {
    profile: {
      name: data.profile?.name || "",
      jobTitle: data.profile?.job_title || "",
      email: data.profile?.email,
      location: data.profile?.location,
      url: data.profile?.url,
      summary: data.profile?.summary,
    },
    entries: (data.entries || []).map((e) => ({
      type: e.type,
      title: e.title,
      organization: e.organization || "",
      location: e.location,
      startDate: e.start_date,
      endDate: e.end_date,
      description: e.description,
      highlights: e.highlights,
      tools: e.tools,
    })),
    sections: (data.sections || []).map((s) => ({
      name: s.name,
      type: s.type,
    })),
  }
}, { profile: { name: "", jobTitle: "" }, entries: [], sections: [] })

export const blogStore = createAsyncStore(async () => {
  const { posts } = await api.blog()
  return posts.map((p) => ({
    slug: p.slug,
    title: p.title,
    date: p.published_at,
    tags: p.tags || [],
    excerpt: p.excerpt,
    coverImage: p.cover_image,
    content: "",
    readingTime: 1,
  }))
}, [] as { slug: string; title: string; date: string; tags: string[]; excerpt: string; coverImage: string; content: string; readingTime: number }[])

export const galleryStore = createAsyncStore(async () => {
  const { items } = await api.gallery()
  return items.map((i) => ({
    _id: String(i.id),
    title: i.title,
    thumbnailUrl: i.thumbnail_url,
    fullUrl: i.full_url,
    year: i.year,
    category: i.category || [],
    description: i.description,
    muxPlaybackId: i.mux_playback_id,
  }))
}, [])

export const labsStore = createAsyncStore(async () => {
  const { labs } = await api.labs()
  return labs.map(mapLabToEntry)
}, [] as ReturnType<typeof mapLabToEntry>[])

export const likesStore = createAsyncStore(async () => {
  const { categories } = await api.likes()
  return categories.map((c) => ({
    title: c.title,
    items: c.items || [],
  }))
}, [])

export const talksStore = createAsyncStore(async () => {
  const { talks } = await api.talks()
  return talks.map((t) => ({
    title: t.title,
    entryType: t.entry_type as "talk" | "interview",
    year: t.year,
    month: t.month,
    description: t.description,
    links: t.links || [],
    featured: t.featured,
  }))
}, [])

export const minorStore = createAsyncStore(async () => {
  const { items } = await api.minor()
  return items.map((i) => ({
    category: i.category,
    text: i.text,
    year: i.year,
    note: i.note,
  }))
}, [])

export const academiaStore = createAsyncStore(async () => {
  const { entries } = await api.academia()
  return entries.map((e) => ({
    title: e.title,
    authors: e.authors,
    venue: e.venue,
    year: e.year,
    description: e.description,
    thumbnailUrl: e.thumbnail_url,
    paperUrl: e.paper_url,
    codeUrl: e.code_url,
    demoUrl: e.demo_url,
    muxPlaybackId: e.mux_playback_id,
  }))
}, [])

export const giftsStore = createAsyncStore(async () => {
  const data = await api.gifts()
  return {
    title: data.title || "Gifts",
    manifesto: data.manifesto,
    callToAction: data.call_to_action || "Get in touch",
    email: data.contact_email || "hello@stussysenik.com",
  }
}, { title: "Gifts", manifesto: "", callToAction: "Get in touch", email: "hello@stussysenik.com" })
