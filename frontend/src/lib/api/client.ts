// API client — fetches data from backend at /api/*
// In dev, Vite proxies /api to localhost:8000 (Laravel)
import { Schema, Either, ParseResult } from "effect"

const BASE = "/api"

async function fetchJSON<T>(url: string): Promise<T> {
  const res = await fetch(url)
  if (!res.ok) throw new Error(`API ${res.status}: ${res.statusText}`)
  return res.json() as Promise<T>
}

export function validateWith<T>(schema: Schema.Schema<T>, data: unknown): T {
  const result = Schema.decodeUnknownEither(schema)(data) as Either.Either<T, ParseResult.ParseError>
  if (Either.isRight(result)) return result.right
  throw new Error(`Validation failed: ${String(result.left)}`)
}

// ── Types ──

export interface CvProfile {
  id: number
  name: string
  job_title: string
  url: string
  summary: string
  short_bio: string
  location: string
  available: boolean
  email: string
  edition: string
  created_date: string
  same_as: { label: string; url: string }[]
  knows_about: { label: string; level: number }[]
  taglines: { text: string }[]
}

export interface CvEntry {
  id: number
  type: string
  title: string
  organization: string
  location: string
  start_date: string
  end_date: string
  description: string
  highlights: string[]
  tools: string[]
  collaborators: string[]
  url: string
  order: number
}

export interface CvSection {
  id: number
  name: string
  type: string
  order: number
}

export interface CvLanguage {
  id: number
  name: string
  level: string
  order: number
}

export interface WorksEntry {
  id: number
  title: string
  url: string
  link_label: string
  category: string
  description: string
  tools: string[]
  year: number
  month: number
  featured: string
  order: number
}

export interface BlogPost {
  id: number
  title: string
  slug: string
  content: string
  excerpt: string
  tags: string[]
  published_at: string
  cover_image: string
  order: number
}

export interface GalleryItem {
  id: number
  title: string
  thumbnail_url: string
  full_url: string
  category: string[]
  year: number
  description: string
  mux_playback_id: string
  order: number
}

export interface LabEntry {
  id: number
  title: string
  slug: string
  description: string
  status: string
  date: string
  tags: string[]
  memory_budget: number
  entry_point: string
  order: number
}

export interface LikesCategory {
  id: number
  title: string
  items: string[]
  order: number
}

export interface TalksEntry {
  id: number
  entry_type: string
  title: string
  year: number
  month: number
  description: string
  links: { label: string; url: string }[]
  featured: string
  order: number
}

export interface MinorEntry {
  id: number
  category: string
  text: string
  year: number
  note: string
  order: number
}

export interface AcademicEntry {
  id: number
  title: string
  authors: string
  venue: string
  year: number
  description: string
  thumbnail_url: string
  paper_url: string
  code_url: string
  demo_url: string
  mux_playback_id: string
  order: number
}

export interface SiteConfig {
  id: number
  mode: string
  section_order: string[]
  nav_mode: string
  footer_edition: string
  footer_year: string
}

export interface HeroConfig {
  id: number
  show_velocity: boolean
  show_ascii_donut: boolean
  show_ascii_wave: boolean
  show_pixel_art: boolean
  hero_name_size: number
  hero_name_weight: number
}

export interface NavSection {
  id: number
  section_id: string
  label: string
  route: string
  order: number
  visible: boolean
}

export interface GiftsConfig {
  id: number
  title: string
  manifesto: string
  call_to_action: string
  contact_email: string
}

// ── API Functions ──

export const api = {
  hero: () =>
    fetchJSON<{ config: HeroConfig; profile: CvProfile }>(`${BASE}/hero`),

  cv: () =>
    fetchJSON<{ profile: CvProfile; entries: CvEntry[]; sections: CvSection[]; languages: CvLanguage[] }>(`${BASE}/cv`),

  works: () =>
    fetchJSON<{ works: WorksEntry[] }>(`${BASE}/works`),

  blog: () =>
    fetchJSON<{ posts: BlogPost[] }>(`${BASE}/blog`),

  gallery: () =>
    fetchJSON<{ items: GalleryItem[] }>(`${BASE}/gallery`),

  labs: () =>
    fetchJSON<{ labs: LabEntry[] }>(`${BASE}/labs`),

  likes: () =>
    fetchJSON<{ categories: LikesCategory[] }>(`${BASE}/likes`),

  talks: () =>
    fetchJSON<{ talks: TalksEntry[] }>(`${BASE}/talks`),

  minor: () =>
    fetchJSON<{ items: MinorEntry[] }>(`${BASE}/minor`),

  academia: () =>
    fetchJSON<{ entries: AcademicEntry[] }>(`${BASE}/academia`),

  gifts: () =>
    fetchJSON<GiftsConfig>(`${BASE}/gifts`),

  siteConfig: () =>
    fetchJSON<SiteConfig>(`${BASE}/site-config`),

  nav: () =>
    fetchJSON<{ sections: NavSection[] }>(`${BASE}/nav`),
}
