import { Schema, Either, ParseResult } from "effect"

// ─── AST Layout Variants ───────────────────────────────────────

export const Direction = Schema.Literal("vertical", "horizontal")
export type Direction = Schema.Schema.Type<typeof Direction>

export const Ratio = Schema.Literal("halves", "thirds-left", "thirds-right", "golden")
export type Ratio = Schema.Schema.Type<typeof Ratio>

export const Alignment = Schema.Literal("start", "center", "end", "stretch", "between")
export type Alignment = Schema.Schema.Type<typeof Alignment>

export const Spacing = Schema.Literal("xs", "sm", "md", "lg", "xl", "xxl")
export type Spacing = Schema.Schema.Type<typeof Spacing>

export const LayoutVariant = Schema.Union(
  Schema.Struct({ _tag: Schema.Literal("stack"), direction: Direction, spacing: Spacing }),
  Schema.Struct({ _tag: Schema.Literal("split"), ratio: Ratio }),
  Schema.Struct({ _tag: Schema.Literal("grid"), columns: Schema.Number.pipe(Schema.int(), Schema.positive()), gap: Spacing }),
  Schema.Struct({ _tag: Schema.Literal("overlay"), zIndex: Schema.Number.pipe(Schema.int()) }),
  Schema.Struct({ _tag: Schema.Literal("flow"), alignment: Alignment })
)
export type LayoutVariant = Schema.Schema.Type<typeof LayoutVariant>

// ─── Content Block Schemas ─────────────────────────────────────

export const TextBlock = Schema.Struct({
  _tag: Schema.Literal("text"),
  html: Schema.String,
  size: Schema.Literal("body", "small", "large", "heading")
})

export const MediaBlock = Schema.Struct({
  _tag: Schema.Literal("media"),
  url: Schema.String,
  alt: Schema.String,
  aspectRatio: Schema.String,
  playbackId: Schema.optional(Schema.String),
  deviceFrame: Schema.optional(Schema.Literal("ios", "terminal", "browser", "none"))
})

export const CodeBlock = Schema.Struct({
  _tag: Schema.Literal("code"),
  language: Schema.String,
  code: Schema.String
})

export const TableBlock = Schema.Struct({
  _tag: Schema.Literal("table"),
  headers: Schema.Array(Schema.String),
  rows: Schema.Array(Schema.Array(Schema.String))
})

export const ListBlock = Schema.Struct({
  _tag: Schema.Literal("list"),
  items: Schema.Array(Schema.String),
  ordered: Schema.Boolean
})

export const ContentBlock = Schema.Union(TextBlock, MediaBlock, CodeBlock, TableBlock, ListBlock)
export type ContentBlock = Schema.Schema.Type<typeof ContentBlock>

// ─── Section Schemas ───────────────────────────────────────────

export const SectionMeta = Schema.Struct({
  id: Schema.String,
  type: Schema.String,
  label: Schema.String,
  route: Schema.String,
  visible: Schema.Boolean,
  order: Schema.Number
})

export const HeroData = Schema.Struct({
  name: Schema.String,
  tagline: Schema.optional(Schema.String),
  bio: Schema.optional(Schema.String),
  location: Schema.optional(Schema.String),
  available: Schema.Boolean,
  socialLinks: Schema.Array(Schema.Struct({ label: Schema.String, url: Schema.String })),
  showDonut: Schema.Boolean,
  showWave: Schema.Boolean,
  accentColor: Schema.optional(Schema.String)
})

export const WorkEntry = Schema.Struct({
  id: Schema.String,
  title: Schema.String,
  url: Schema.String,
  category: Schema.optional(Schema.String),
  description: Schema.optional(Schema.String),
  year: Schema.optional(Schema.Number),
  preview: Schema.optional(Schema.String),
  previewMode: Schema.optional(Schema.Literal("live", "static", "video")),
  accentColor: Schema.optional(Schema.String),
  tools: Schema.optional(Schema.Array(Schema.String))
})

export const BlogPost = Schema.Struct({
  slug: Schema.String,
  title: Schema.String,
  excerpt: Schema.optional(Schema.String),
  publishedAt: Schema.String,
  tags: Schema.Array(Schema.String),
  coverImage: Schema.optional(Schema.String)
})

// ─── Page Data Schema ──────────────────────────────────────────

export const PageData = Schema.Struct({
  pageId: Schema.String,
  route: Schema.String,
  title: Schema.String,
  description: Schema.optional(Schema.String),
  layout: LayoutVariant,
  sections: Schema.Array(ContentBlock),
  meta: Schema.Struct({
    navLabel: Schema.optional(Schema.String),
    robots: Schema.optional(Schema.String),
    ogImage: Schema.optional(Schema.String)
  })
})
export type PageData = Schema.Schema.Type<typeof PageData>

// ─── Navigation State Schema ───────────────────────────────────

export const NavigationState = Schema.Struct({
  currentPage: Schema.String,
  previousPage: Schema.NullOr(Schema.String),
  scrollPosition: Schema.Number,
  direction: Schema.Literal("forward", "back"),
  transition: Schema.Literal("idle", "exiting", "entering")
})
export type NavigationState = Schema.Schema.Type<typeof NavigationState>

// ─── Runtime Config Schema ─────────────────────────────────────

export const RuntimeConfig = Schema.Struct({
  navItems: Schema.Array(Schema.Struct({
    label: Schema.String,
    route: Schema.String,
    order: Schema.Number,
    visible: Schema.Boolean,
    archived: Schema.Boolean
  })),
  siteConfig: Schema.Struct({
    mode: Schema.Literal("one-page", "multi-page", "reader", "disabled"),
    navMode: Schema.Literal("sidebar", "drawer", "hybrid"),
    footerEdition: Schema.optional(Schema.String),
    footerYear: Schema.optional(Schema.String)
  }),
  featureFlags: Schema.Array(Schema.Struct({
    key: Schema.String,
    enabled: Schema.Boolean,
    category: Schema.optional(Schema.String)
  }))
})
export type RuntimeConfig = Schema.Schema.Type<typeof RuntimeConfig>

// ─── Validation Helpers ────────────────────────────────────────

export const validatePageData = (data: unknown): Either.Either<PageData, ParseResult.ParseError> =>
  Schema.decodeUnknownEither(PageData)(data)

export const validateRuntimeConfig = (data: unknown): Either.Either<RuntimeConfig, ParseResult.ParseError> =>
  Schema.decodeUnknownEither(RuntimeConfig)(data)

export const validateNavigationState = (data: unknown): Either.Either<NavigationState, ParseResult.ParseError> =>
  Schema.decodeUnknownEither(NavigationState)(data)
