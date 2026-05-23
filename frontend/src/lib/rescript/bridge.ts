// ReScript → TypeScript bridge — compiled LayoutAST.bs.mjs provides layout functions
// Auto-generated from LayoutAST.res — edit the .res file, then run `npx rescript build`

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

type LayoutASTModule = {
  layoutToClass: (v: LayoutVariant) => string
  sectionTypeToClass: (s: SectionType) => string
  sectionWrapper: (s: SectionType, l: LayoutVariant, top: boolean, bottom: boolean) => string
  gridColumnClass: (cols: number) => string
  splitWidths: (r: Ratio) => [string, string]
}

let _mod: LayoutASTModule | null = null

async function ensureMod(): Promise<LayoutASTModule> {
  if (!_mod) {
    _mod = await import("./LayoutAST.bs.mjs")
  }
  return _mod!
}

export const layoutToClass = (v: LayoutVariant): string =>
  _mod ? _mod.layoutToClass(v) : "flex flex-col p-3"

export const sectionTypeToClass = (s: SectionType): string =>
  _mod ? _mod.sectionTypeToClass(s) : ""

export const sectionWrapper = (s: SectionType, l: LayoutVariant, top: boolean, bottom: boolean): string =>
  _mod ? _mod.sectionWrapper(s, l, top, bottom) : "p-3"

export const gridColumnClass = (cols: number): string =>
  _mod ? _mod.gridColumnClass(cols) : "w-full"

export const splitWidths = (r: Ratio): [string, string] =>
  _mod ? _mod.splitWidths(r) : ["w-full", "w-full"]

export { ensureMod }
