// ReScript → TypeScript bridge — compiled LayoutAST.bs.mjs provides layout functions
// Auto-generated from LayoutAST.res — edit the .res file, then run `npx rescript build`

import {
  layoutToClass as rescriptLayoutToClass,
  sectionTypeToClass as rescriptSectionTypeToClass,
  sectionWrapper as rescriptSectionWrapper,
  gridColumnClass as rescriptGridColumnClass,
  splitWidths as rescriptSplitWidths,
} from "./LayoutAST.bs.mjs"

export type Direction = "vertical" | "horizontal"
export type Ratio = "halves" | "thirds-left" | "thirds-right" | "golden"
export type Alignment = "start" | "center" | "end" | "stretch" | "between"
export type Spacing = "xs" | "sm" | "md" | "lg" | "xl" | "xxl"

export type LayoutVariant =
  | { _tag: "stack"; direction: Direction; spacing: Spacing }
  | { _tag: "split"; ratio: Ratio }
  | { _tag: "grid"; columns: number; gap: Spacing }
  | { _tag: "overlay"; zIndex: number }
  | { _tag: "flow"; alignment: Alignment }

export type SectionType =
  | "hero" | "works" | "cv" | "terminal" | "os"
  | "process" | "gallery" | "blog" | "minimal" | "hire"
  | "labs" | "talks" | "gifts" | "minor" | "likes"
  | "media" | "scratchpad" | "admin"

export const layoutToClass = rescriptLayoutToClass as (v: LayoutVariant) => string
export const sectionTypeToClass = rescriptSectionTypeToClass as (s: SectionType) => string
export const sectionWrapper = rescriptSectionWrapper as (s: SectionType, l: LayoutVariant, top: boolean, bottom: boolean) => string
export const gridColumnClass = rescriptGridColumnClass as (cols: number) => string
export const splitWidths = rescriptSplitWidths as (r: Ratio) => [string, string]
