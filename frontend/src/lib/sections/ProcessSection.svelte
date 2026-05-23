<script lang="ts">
  import { createActor } from "xstate"
  import { processMachine, STEPS, PRINCIPLES, type ProcessContext } from "$lib/xstate/processMachine"
  import Dialog from "$lib/components/Dialog.svelte"

  // ─── XState Actor ──────────────────────────────────────────────
  const actor = createActor(processMachine).start()
  let snapshot = $state(actor.getSnapshot())
  let ctx = $derived(snapshot.context as ProcessContext)
  let stateName = $derived(snapshot.value as string)

  actor.subscribe((s) => {
    snapshot = s
  })

  // Auto-cycle timer
  let intervalId: ReturnType<typeof setInterval> | null = null
  $effect(() => {
    if (stateName === "cycleAnimation") {
      intervalId = setInterval(() => actor.send({ type: "TICK" }), 3000)
    } else {
      if (intervalId) clearInterval(intervalId)
    }
    return () => {
      if (intervalId) clearInterval(intervalId)
    }
  })

  const selectStep = (index: number) => actor.send({ type: "SELECT_STEP", index })
  const dismissStep = () => actor.send({ type: "DISMISS_STEP" })
  const toggleCycle = () => actor.send({ type: "TOGGLE_CYCLE" })

  // ─── SVG Geometry ──────────────────────────────────────────────
  const center = 150
  const radius = 80
  const nodeW = 64
  const nodeH = 20

  const getNodePos = (i: number) => {
    const angle = (i / 3) * Math.PI * 2 - Math.PI / 2
    return {
      cx: center + Math.cos(angle) * radius,
      cy: center + Math.sin(angle) * radius,
      angle,
    }
  }

  // ─── Dialog sync ───────────────────────────────────────────────
  const activeStepData = $derived(
    ctx.activeStep != null ? STEPS[ctx.activeStep] : null
  )

  let dialogOpenLocal = $state(false)
  $effect(() => {
    dialogOpenLocal = stateName === "stepDetail" && ctx.activeStep != null
  })
  $effect(() => {
    if (!dialogOpenLocal && stateName === "stepDetail") {
      dismissStep()
    }
  })

  const onOpenChange = (o: boolean) => {
    dialogOpenLocal = o
  }
</script>

<div section-process>
  <!-- Header -->
  <div mb="6">
    <span text="xs" font="mono" tracking="wide" uppercase class="opacity-50">
      Methodology
    </span>
    <h1 text="3xl lg:4xl" font="bold" mt="1" mb="2" leading="tight">
      Imagine. Re-think. Ship.
    </h1>
    <div flex="~" gap="3" items="center" mt="2">
      <button
        onclick={toggleCycle}
        border="~ black"
        bg={ctx.isAnimating ? "black" : "white"}
        text={ctx.isAnimating ? "white sm" : "black sm"}
        font="mono"
        p="1" px="2"
        class="cursor-pointer rounded-0"
        aria-label={ctx.isAnimating ? "Stop cycle animation" : "Start cycle animation"}
      >
        {ctx.isAnimating ? "■ STOP" : "▶ PLAY"}
      </button>
      <span text="xs" font="mono" class="opacity-50">
        iteration {ctx.iteration}
      </span>
      <span
        text="xs"
        font="mono"
        class="opacity-30"
        title={stateName === "cycleAnimation" ? "Animating" : "Idle"}
      >
        [{stateName === "cycleAnimation" ? "●●●" : "●○○"}]
      </span>
    </div>
  </div>

  <div flex="~ col lg:row" gap="6">
    <!-- Left: SVG Cycle Diagram -->
    <div class="w-full lg:w-2/5" position="sticky top-4" style="align-self: flex-start">
      <div border="~ black" rounded="0" p="4">
        <svg viewBox="0 0 300 300" class="w-full">
          <!-- Center label -->
          <text
            x={center}
            y={center - 55}
            text-anchor="middle"
            font-family="monospace"
            font-size="10"
            fill="#000"
            class="opacity-40"
          >
            DESIGN ENGINEERING
          </text>

          <!-- Connecting arcs (outer ring) -->
          <circle
            cx={center}
            cy={center}
            r={radius}
            fill="none"
            stroke="#000"
            stroke-width="1"
            stroke-dasharray="4 4"
            class="opacity-20"
          />

          <!-- Phase nodes -->
          {#each STEPS as step, i}
            {@const pos = getNodePos(i)}
            {@const isActive = ctx.cyclePhase === i && stateName === "cycleAnimation"}
            {@const isSelected = ctx.activeStep === i}

            <!-- Node background -->
            <rect
              x={pos.cx - nodeW / 2}
              y={pos.cy - nodeH / 2}
              width={nodeW}
              height={nodeH}
              fill={isActive || isSelected ? "#000" : "none"}
              stroke="#000"
              stroke-width={isActive ? 2 : 1}
              rx="0"
              class="cursor-pointer"
              style="transition: fill 0.2s"
              onclick={() => selectStep(i)}
              onkeydown={(e: KeyboardEvent) => {
                if (e.key === "Enter" || e.key === " ") selectStep(i)
              }}
              tabindex="0"
              role="button"
              aria-label={`View ${step.title} details`}
            />

            <!-- Node label -->
            <text
              x={pos.cx}
              y={pos.cy + 5}
              text-anchor="middle"
              font-family="monospace"
              font-size="10"
              font-weight="bold"
              fill={isActive || isSelected ? "#fff" : "#000"}
              class="pointer-events-none"
            >
              {step.title}
            </text>

            <!-- Phase number badge -->
            <text
              x={pos.cx}
              y={pos.cy - 18}
              text-anchor="middle"
              font-family="monospace"
              font-size="8"
              fill="#000"
              class="opacity-30 pointer-events-none"
            >
              0{step.number}
            </text>

            <!-- Arrow to next phase -->
            {@const next = getNodePos((i + 1) % 3)}
            {@const dx = next.cx - pos.cx}
            {@const dy = next.cy - pos.cy}
            {@const dist = Math.sqrt(dx * dx + dy * dy)}
            {@const ux = dx / dist}
            {@const uy = dy / dist}
            {@const startX = pos.cx + ux * (nodeW / 2)}
            {@const startY = pos.cy + uy * (nodeH / 2)}
            {@const endX = next.cx - ux * (nodeW / 2)}
            {@const endY = next.cy - uy * (nodeH / 2)}
            <line
              x1={startX}
              y1={startY}
              x2={endX}
              y2={endY}
              stroke="#000"
              stroke-width={isActive ? 2 : 1}
              marker-end="url(#arrowhead)"
              class={stateName === "cycleAnimation" ? "opacity-80" : "opacity-30"}
            />
          {/each}

          <!-- Arrow marker -->
          <defs>
            <marker
              id="arrowhead"
              viewBox="0 0 10 10"
              refX="5"
              refY="5"
              markerWidth="6"
              markerHeight="6"
              orient="auto-start-reverse"
            >
              <path d="M 0 0 L 10 5 L 0 10 z" fill="#000" />
            </marker>
          </defs>
        </svg>
      </div>

      <!-- Principle cards -->
      <div mt="4">
        {#each PRINCIPLES as p, i}
          <div border="~ black" rounded="0" p="3" mb="3">
            <div flex="~" items="center" gap="2" mb="1">
              <span
                w="2" h="2"
                display="inline-block"
                bg="black"
                class="flex-shrink-0"
              />
              <span text="xs" font="mono" tracking="wide" class="font-bold">
                {p.title}
              </span>
              <span text="xs" class="opacity-20">→ phase {i + 1}</span>
            </div>
            <p text="sm" class="opacity-60" m="0">{p.description}</p>
          </div>
        {/each}
      </div>

      <!-- Manifesto footer -->
      <div mt="4" p="4" border="~ black dashed" rounded="0">
        <p text="sm" font="mono" class="opacity-50" m="0">
          The route should explain the system, not only describe taste.
        </p>
      </div>
    </div>

    <!-- Right: Steps panel -->
    <div class="w-full lg:w-3/5">
      {#each STEPS as step, i}
        {@const isCurrentPhase = ctx.cyclePhase === i && stateName === "cycleAnimation"}
        <button
          onclick={() => selectStep(i)}
          border={isCurrentPhase ? "2 black" : "~ black"}
          rounded="0"
          p="4"
          mb="4"
          w="full"
          text="left"
          bg="white"
          class="cursor-pointer"
          style="transition: box-shadow 0.2s, border-width 0.2s; {isCurrentPhase ? 'box-shadow: 0 0 0 1px #000' : ''}"
          aria-label={`View ${step.title} details`}
        >
          <div flex="~" items="baseline" gap="2" mb="2">
            <span
              text="3xl"
              font="bold"
              class={isCurrentPhase ? "opacity-80" : "opacity-20"}
              style={isCurrentPhase ? "color: #000" : ""}
            >
              0{step.number}
            </span>
            <h3 text="xl" font="bold" m="0">{step.title}</h3>
            {#if isCurrentPhase}
              <span text="xs" font="mono" bg="black" class="text-white rounded-0 ml-auto" p="1">
                ACTIVE
              </span>
            {/if}
          </div>
          <p text="body" leading="relaxed" class="opacity-70" m="0">
            {step.description}
          </p>
          {#if i < STEPS.length - 1}
            <div mt="3" text="center" class="opacity-20" aria-hidden="true">↓</div>
          {/if}
        </button>
      {/each}

      <!-- Stack trace -->
      <div mt="6" p="4" border="~ black" rounded="0" bg="black" text="white">
        <p text="xs" font="mono" m="0" class="opacity-50">UI STACK</p>
        <p text="sm" font="mono" m="0" mt="1">
          XState processMachine → Svelte 5 runes → UnoCSS attributify → Bits UI Dialog → Effect/Schema
        </p>
        <p text="xs" font="mono" m="0" mt="2" class="opacity-30">
          State: {stateName} | Iteration: {ctx.iteration} | Active: {ctx.activeStep ?? "none"}
        </p>
      </div>
    </div>
  </div>

  <!-- Bits UI Dialog for step detail -->
  {#if activeStepData}
    <Dialog bind:open={dialogOpenLocal} title={activeStepData.title} onOpenChange={onOpenChange}>
      <div>
        <div flex="~" items="baseline" gap="2" mb="3">
          <span text="2xl" font="bold" class="opacity-30">0{activeStepData.number}</span>
          <span text="xs" font="mono" tracking="wide" uppercase class="opacity-50">
            Phase {activeStepData.number} of 3
          </span>
        </div>
        <p text="body" leading="relaxed" class="opacity-80">
          {activeStepData.description}
        </p>

        <div mt="4" border="t black" pt="4">
          <p text="xs" font="mono" class="opacity-40" m="0">RELATED PRINCIPLE</p>
          <p text="sm" font="mono" mt="1" class="opacity-60">
            {PRINCIPLES[activeStepData.number - 1].title}: {PRINCIPLES[activeStepData.number - 1].description}
          </p>
        </div>

        <div mt="4" flex="~" gap="2">
          {#if activeStepData.number > 1}
            <button
              onclick={() => selectStep(activeStepData.number - 2)}
              border="~ black" bg="white" p="1" px="3" text="xs" font="mono"
              class="cursor-pointer rounded-0"
            >
              ← {STEPS[activeStepData.number - 2].title}
            </button>
          {/if}
          {#if activeStepData.number < 3}
            <button
              onclick={() => selectStep(activeStepData.number)}
              border="~ black" bg="black" text="white xs" font="mono" p="1" px="3"
              class="cursor-pointer rounded-0 ml-auto"
            >
              {STEPS[activeStepData.number].title} →
            </button>
          {/if}
        </div>
      </div>
    </Dialog>
  {/if}
</div>
