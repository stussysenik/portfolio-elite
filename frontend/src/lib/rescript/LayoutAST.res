// ReScript source — UnoCSS CSS class output for the Svelte/TypeScript bridge
// Compile with: npx rescript build -with-deps

type direction = Vertical | Horizontal
type ratio = Halves | ThirdsLeft | ThirdsRight | Golden
type alignment = Start | Center | End | Stretch | Between
type spacing = XS | SM | MD | LG | XL | XXL

type layoutVariant =
  | @as("stack") Stack(direction, spacing)
  | @as("split") Split(ratio)
  | @as("grid") Grid(int, spacing)
  | @as("overlay") Overlay(int)
  | @as("flow") Flow(alignment)

type sectionType =
  | @as("hero") Hero
  | @as("works") Works
  | @as("cv") CV
  | @as("terminal") Terminal
  | @as("os") OS
  | @as("process") Process
  | @as("gallery") Gallery
  | @as("blog") Blog
  | @as("minimal") Minimal
  | @as("hire") Hire
  | @as("labs") Labs
  | @as("talks") Talks
  | @as("gifts") Gifts
  | @as("minor") Minor
  | @as("likes") Likes
  | @as("media") Media
  | @as("scratchpad") Scratchpad
  | @as("admin") Admin

let spacingVal = (s: spacing): string =>
  switch s {
  | XS => "1"
  | SM => "2"
  | MD => "3"
  | LG => "4"
  | XL => "5"
  | XXL => "6"
  }

let gapVal = (s: spacing): string =>
  switch s {
  | XS => "1"
  | SM => "2"
  | MD => "4"
  | LG => "6"
  | XL => "8"
  | XXL => "12"
  }

// layoutToClass: converts a layout variant to UnoCSS class string
@module("LayoutAST")
let layoutToClass = (v: layoutVariant): string =>
  switch v {
  | Stack(Vertical, s) => "flex flex-col p-" ++ spacingVal(s)
  | Stack(Horizontal, s) => "flex gap-" ++ gapVal(s) ++ " p-" ++ spacingVal(s)
  | Split(_) => "flex flex-wrap"
  | Grid(_, s) => "flex flex-wrap gap-" ++ gapVal(s) ++ " p-" ++ spacingVal(s)
  | Overlay(_) => "relative"
  | Flow(_) => "flex flex-wrap"
  }

// sectionTypeToClass: converts a section type to UnoCSS class string
@module("LayoutAST")
let sectionTypeToClass = (st: sectionType): string =>
  switch st {
  | Hero => "py-6 lg:py-7 border-b border-black"
  | Works => "py-4 border-t border-black"
  | CV => "py-4 max-w-3xl mx-auto"
  | Terminal => "bg-black text-white p-0 overflow-hidden"
  | OS => "bg-black text-white p-0"
  | Process => "py-4"
  | Gallery => "py-3"
  | Blog => "py-4 max-w-3xl"
  | Minimal => "py-2"
  | Hire => "py-6 lg:py-7"
  | Labs => "py-4"
  | Talks => "py-4"
  | Gifts => "py-4"
  | Minor => "py-4"
  | Likes => "py-4"
  | Media => "py-3"
  | Scratchpad => "py-4 max-w-xl mx-auto"
  | Admin => "p-2"
  }

// sectionWrapper: combines section type and layout with optional borders
@module("LayoutAST")
let sectionWrapper = (st: sectionType, l: layoutVariant, top: bool, bottom: bool): string => {
  let base = sectionTypeToClass(st) ++ " " ++ layoutToClass(l)
  let withTop = if top {base ++ " border-t border-black"} else {base}
  if bottom {withTop ++ " border-b border-black"} else {withTop}
}

// gridColumnClass: responsive column width for a given column count
@module("LayoutAST")
let gridColumnClass = (cols: int): string =>
  switch cols {
  | 1 => "w-full"
  | 2 => "w-full md:w-1/2"
  | 3 => "w-full md:w-1/2 lg:w-1/3"
  | 4 => "w-full md:w-1/2 lg:w-1/4"
  | _ => "w-full md:w-1/2 lg:w-1/3"
  }

// splitWidths: returns (leftClass, rightClass) for a split ratio
@module("LayoutAST")
let splitWidths = (r: ratio): (string, string) =>
  switch r {
  | Halves => ("w-full lg:w-1/2", "w-full lg:w-1/2")
  | ThirdsLeft => ("w-full lg:w-1/3", "w-full lg:w-2/3")
  | ThirdsRight => ("w-full lg:w-2/3", "w-full lg:w-1/3")
  | Golden => ("w-full lg:w-2/5", "w-full lg:w-3/5")
  }
