import { createMachine, assign } from "xstate"

export interface ProcessContext {
  activeStep: number | null
  cyclePhase: number
  isAnimating: boolean
  iteration: number
}

export type ProcessEvent =
  | { type: "SELECT_STEP"; index: number }
  | { type: "DISMISS_STEP" }
  | { type: "TOGGLE_CYCLE" }
  | { type: "TICK" }

export const processMachine = createMachine({
  id: "process",
  initial: "overview",
  context: {
    activeStep: null,
    cyclePhase: 0,
    isAnimating: false,
    iteration: 0,
  } as ProcessContext,
  types: {} as { context: ProcessContext; events: ProcessEvent },
  states: {
    overview: {
      on: {
        SELECT_STEP: {
          target: "stepDetail",
          actions: assign({
            activeStep: ({ event }) => event.index,
          }),
        },
        TOGGLE_CYCLE: {
          target: "cycleAnimation",
          actions: assign({
            isAnimating: true,
          }),
        },
      },
    },
    stepDetail: {
      on: {
        DISMISS_STEP: {
          target: "overview",
          actions: assign({
            activeStep: null,
          }),
        },
      },
    },
    cycleAnimation: {
      on: {
        TOGGLE_CYCLE: {
          target: "overview",
          actions: assign({
            isAnimating: false,
          }),
        },
        TICK: {
          actions: assign({
            cyclePhase: ({ context }) =>
              (context.cyclePhase + 1) % 3,
            iteration: ({ context }) =>
              context.cyclePhase === 2
                ? context.iteration + 1
                : context.iteration,
          }),
        },
      },
    },
  },
})

export const STEPS = [
  {
    number: 1,
    title: "IMAGINE",
    description:
      "Define the problem space. Research constraints. Map the edges of what's possible. The first output is not a design — it's a set of questions that narrow the solution space.",
  },
  {
    number: 2,
    title: "RE-THINK",
    description:
      "Challenge every assumption. What if the backend is wrong? What if the problem doesn't need a UI? Find the minimal intervention that produces maximum leverage.",
  },
  {
    number: 3,
    title: "SHIP",
    description:
      "Build the smallest thing that proves the thesis. Test it against real constraints. Document the failure modes. Ship is not the end — it's the beginning of the feedback loop.",
  },
] as const

export const PRINCIPLES = [
  {
    title: "INPUTS",
    description:
      "Problems, constraints, and materials. Nothing enters the pipe without being questioned.",
  },
  {
    title: "BOUNDARY",
    description:
      "The edge between design and engineering. This is where I operate. This is where the work happens.",
  },
  {
    title: "OUTPUTS",
    description:
      "Systems, not artifacts. A shipped feature is a proof, not a conclusion. Every output is an input to the next cycle.",
  },
] as const
