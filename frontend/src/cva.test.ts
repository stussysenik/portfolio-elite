import { describe, it, expect } from "vitest"
import { section, card, button, text, gridItem } from "$lib/cva"

describe("CVA variants", () => {
  it("section renders hero type", () => {
    const result = section({ type: "hero" })
    expect(result).toContain("section-pad")
    expect(result).toContain("py-12")
  })

  it("section renders border variants", () => {
    expect(section({ border: "top" })).toContain("border-t")
    expect(section({ border: "bottom" })).toContain("border-b")
    expect(section({ border: "none" })).toBe("section-pad py-4")
  })

  it("card renders intents", () => {
    expect(card({ intent: "inverted" })).toContain("bg-ink")
    expect(card({ intent: "inverted" })).toContain("text-ivory")
  })

  it("card has interactive state", () => {
    expect(card({ interactive: true })).toContain("hover")
    expect(card({ interactive: true })).toContain("cursor-pointer")
  })

  it("button renders sizes", () => {
    const sm = button({ size: "sm" })
    expect(sm).toContain("px-3")
    const lg = button({ size: "lg" })
    expect(lg).toContain("px-6")
  })

  it("text renders display size with font-display", () => {
    const display = text({ size: "display", family: "display" })
    expect(display).toContain("text-2xl")
    expect(display).toContain("font-display")
  })

  it("grid item renders responsive cols", () => {
    const col3 = gridItem({ cols: 3 })
    expect(col3).toContain("w-full")
    expect(col3).toContain("md:w-1/2")
    expect(col3).toContain("lg:w-1/3")
  })
})
