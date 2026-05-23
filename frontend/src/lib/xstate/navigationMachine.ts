import { createMachine, assign } from "xstate"
import type { NavigationState } from "../effect/schemas"

interface NavContext {
  currentPage: string
  previousPage: string | null
  scrollPosition: number
  direction: "forward" | "back"
  history: string[]
}

type NavEvent =
  | { type: "NAVIGATE"; page: string }
  | { type: "NAVIGATION_ERROR"; error: string }
  | { type: "RETRY" }
  | { type: "SCROLL"; position: number }
  | { type: "TRANSITION_COMPLETE" }

export const navigationMachine = createMachine({
  id: "navigation",
  initial: "idle",
  context: {
    currentPage: "/",
    previousPage: null,
    scrollPosition: 0,
    direction: "forward",
    history: ["/"]
  } as NavContext,
  types: {} as { context: NavContext; events: NavEvent },
  states: {
    idle: {
      on: {
        NAVIGATE: {
          target: "exiting",
          actions: assign({
            previousPage: ({ context }) => context.currentPage,
            currentPage: ({ event }) => event.page,
            direction: ({ context, event }) => {
              const currentIdx = context.history.indexOf(event.page)
              return currentIdx >= 0 ? "back" : "forward"
            },
            history: ({ context, event }) => {
              const newHistory = [...context.history, event.page]
              return newHistory.slice(-10)
            }
          })
        },
        SCROLL: {
          actions: assign({
            scrollPosition: ({ event }) => event.position
          })
        }
      }
    },
    exiting: {
      entry: "startViewTransition",
      after: {
        300: "entering"
      }
    },
    entering: {
      entry: "renderNewPage",
      after: {
        100: "idle"
      }
    },
    error: {
      on: {
        RETRY: {
          target: "idle",
          actions: assign({
            previousPage: null
          })
        }
      }
    }
  }
})

// Derived snapshot for the Svelte store
export const getNavigationSnapshot = (state: NavContext): NavigationState => ({
  currentPage: state.currentPage,
  previousPage: state.previousPage,
  scrollPosition: state.scrollPosition,
  direction: state.direction,
  transition: state.currentPage === state.previousPage ? "idle" : "entering"
})
