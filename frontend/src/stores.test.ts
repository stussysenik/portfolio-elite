import { describe, it, expect } from "vitest"
import { get } from "svelte/store"
import { navigationState, navigateTo, runtimeConfig, setRuntimeConfig, visibleNavItems } from "$lib/stores"
import type { RuntimeConfig } from "$lib/effect/schemas"
import { tokens } from "$lib/styles/tokens"

describe("Navigation store", () => {
  it("starts at home page", () => {
    const state = get(navigationState)
    expect(state.currentPage).toBe("/")
    expect(state.transition).toBe("idle")
  })

  it("navigates to a new page", async () => {
    navigateTo("/works")
    // Wait for actor to process
    await new Promise((r) => setTimeout(r, 50))
    const state = get(navigationState)
    expect(state.currentPage).toBe("/works")
    expect(state.previousPage).toBe("/")
    expect(state.direction).toBe("forward")
  })
})

describe("Runtime config store", () => {
  it("starts with empty nav items", () => {
    const config = get(runtimeConfig)
    expect(config.navItems).toEqual([])
    expect(config.siteConfig.mode).toBe("multi-page")
  })

  it("updates config and derived visible items", () => {
    const config: RuntimeConfig = {
      navItems: [
        { label: "Home", route: "/", visible: true, archived: false, order: 1 },
        { label: "Hidden", route: "/hidden", visible: false, archived: false, order: 2 },
        { label: "Archived", route: "/old", visible: true, archived: true, order: 3 },
        { label: "Works", route: "/works", visible: true, archived: false, order: 4 },
      ],
      siteConfig: { mode: "multi-page", navMode: "sidebar" },
      featureFlags: [],
    }
    setRuntimeConfig(config)

    const items = get(visibleNavItems)
    expect(items).toHaveLength(2)
    expect(items[0].label).toBe("Home")
    expect(items[1].label).toBe("Works")
  })
})

describe("Design tokens", () => {
  it("has required color tokens", () => {
    expect(tokens.colors.ivory).toBeDefined()
    expect(tokens.colors.ink).toBeDefined()
    expect(tokens.colors.accent).toBeDefined()
  })

  it("has typography tokens", () => {
    expect(tokens.typography.display).toContain("Bricolage Grotesque")
    expect(tokens.typography.body).toContain("Satoshi")
    expect(tokens.typography.mono).toContain("JetBrains Mono")
  })
})
