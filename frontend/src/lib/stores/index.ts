import { writable, derived } from "svelte/store"
import { createActor } from "xstate"
import { navigationMachine, getNavigationSnapshot } from "../xstate/navigationMachine"
import type { NavigationState, RuntimeConfig } from "../effect/schemas"

// ─── Navigation Store ──────────────────────────────────────────

const navActor = createActor(navigationMachine).start()

export const navigationState = writable<NavigationState>({
  currentPage: "/",
  previousPage: null,
  scrollPosition: 0,
  direction: "forward",
  transition: "idle",
})

navActor.subscribe((snapshot) => {
  navigationState.set(getNavigationSnapshot(snapshot.context))
})

export const navigateTo = (page: string) => {
  navActor.send({ type: "NAVIGATE", page })
}

export const updateScroll = (position: number) => {
  navActor.send({ type: "SCROLL", position })
}

// ─── Runtime Config Store ──────────────────────────────────────

export const runtimeConfig = writable<RuntimeConfig>({
  navItems: [],
  siteConfig: {
    mode: "multi-page",
    navMode: "sidebar",
  },
  featureFlags: [],
})

export const setRuntimeConfig = (config: RuntimeConfig) => {
  runtimeConfig.set(config)
}

// ─── Derived Stores ────────────────────────────────────────────

export const visibleNavItems = derived(runtimeConfig, ($config) =>
  $config.navItems.filter((item) => item.visible && !item.archived).sort((a, b) => a.order - b.order)
)

export const isWipBannerEnabled = derived(runtimeConfig, ($config) =>
  $config.featureFlags.some((f) => f.key === "wip_banner" && f.enabled)
)

export const siteMode = derived(runtimeConfig, ($config) => $config.siteConfig.mode)

export const navMode = derived(runtimeConfig, ($config) => $config.siteConfig.navMode)

// ─── Page Data Store ───────────────────────────────────────────

export const pageData = writable<any>(null)

export const setPageData = (data: any) => {
  pageData.set(data)
}
