<script lang="ts">
  // Terminal — no VE dependency. Uses UnoCSS classes and inline color for green prompt.

  interface Props {
    embedded?: boolean
  }

  let { embedded = false }: Props = $props()

  let input = $state("")
  let history = $state<{ type: "input" | "output"; text: string }[]>([])
  let inputEl = $state<HTMLInputElement>()

  const welcome = ["Portfolio Terminal v1.0 | type 'help' for commands", "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"]

  const commands: Record<string, () => string[]> = {
    help: () => [
      "whoami · neofetch · works · skills · links",
      "fortune · date · clear · help",
    ],
    whoami: () => ['MENGXUAN "SENIK" ZOU — Design Engineer'],
    neofetch: () => [
      "OS: Portfolio OS v1.0 · Kernel: Phoenix/Elixir",
      `Shell: Terminal v1.0 · Uptime: ${Math.floor(Math.random() * 999)}d`,
      "Packages: unocss, svelte, rescript, xstate, effect",
      "WM: UnoCSS · Terminal: Alacritty",
    ],
    works: () => [
      "mymind.com clone · iPod Emulator · AR Face Filter",
      "Typewriter · Clean Writer · PH-213 Viz",
      "DVD Animation · @WAVELENGTH RADIO",
    ],
    skills: () => [
      "Elixir/Phoenix ████████░░ 80% · TypeScript █████████░ 90%",
      "Svelte █████████░ 90% · Rust/WASM ██████░░░░ 60%",
      "Design Systems ██████████ 100%",
    ],
    links: () => ["github.com/stussysenik · linkedin.com/in/stussysenik"],
    fortune: () => {
      const f = [
        "The best code is no code at all.",
        "Layout is computable data, not mutable style.",
        "State is a directed acyclic graph — not a tree.",
      ]
      return [f[Math.floor(Math.random() * f.length)]]
    },
    date: () => [new Date().toISOString()],
    clear: () => { history = []; return [] },
  }

  const execute = (cmd: string) => {
    const name = cmd.trim().split(/\s+/)[0]
    const handler = commands[name]
    const output = handler ? handler() : [`command not found: ${name}`]
    history = [...history, { type: "input", text: cmd }, ...output.map((t) => ({ type: "output" as const, text: t }))]
    input = ""
  }

  let hIdx = $state(-1)
  const inputs = $derived(history.filter((h) => h.type === "input"))

  const onKey = (e: KeyboardEvent) => {
    if (e.key === "Enter") return execute(input)
    if (e.key === "ArrowUp" && inputs.length > 0 && hIdx < inputs.length - 1) {
      hIdx++
      input = inputs[inputs.length - 1 - hIdx].text
    }
    if (e.key === "ArrowDown") {
      if (hIdx > 0) {
        hIdx--
        input = inputs[inputs.length - 1 - hIdx].text
      } else {
        hIdx = -1
        input = ""
      }
    }
  }

  $effect(() => {
    requestAnimationFrame(() => {
      const c = document.getElementById("term-scroll")
      if (c) c.scrollTop = c.scrollHeight
    })
  })

  $effect(() => { inputEl?.focus() })
</script>

<div class={embedded ? "h-64" : "h-screen"} flex="~ col">
  <!-- Title bar -->
  <div flex="~" p="2" bg="black" text="white" border="b white" class="flex-shrink-0">
    <span text="xs" font="mono" tracking="wide" uppercase>TERMINAL</span>
    <span text="xs" class="ml-2 opacity-50">— portfolio-elite</span>
    <span text="xs" class="ml-auto opacity-50">zsh</span>
  </div>

  <!-- Output area -->
  <div id="term-scroll" flex="1" overflow="y-auto" p="2" bg="black" text="white" font="mono" class="text-xs" style="font-size:12px;line-height:1.6;font-variant-ligatures:none">
    {#each welcome as line}
      <div class="opacity-50">{line}</div>
    {/each}
    {#each history as entry}
      {#if entry.type === "input"}
        <div flex="~">
          <span style="color:#00ff00;font-weight:700">visitor@portfolio</span>
          <span text="white">:</span>
          <span text="blue-400">~</span>
          <span text="white">$ </span>
          <span>{entry.text}</span>
        </div>
      {:else}
        <div class="opacity-80" style="white-space: pre-wrap">{entry.text}</div>
      {/if}
    {/each}

    <!-- Input -->
    <div flex="~">
      <span style="color:#00ff00;font-weight:700">visitor@portfolio</span>
      <span text="white">:</span>
      <span text="blue-400">~</span>
      <span text="white">$ </span>
      <input
        bind:this={inputEl}
        bind:value={input}
        onkeydown={onKey}
        bg="transparent" border="none" text="white" outline="none"
        flex="1" font="mono" class="text-xs" style="font-size:12px;line-height:1.6;font-variant-ligatures:none"
        autocomplete="off" spellcheck="false"
      />
    </div>
  </div>

  <!-- Footer bar -->
   <div flex="~" p="1" bg="black" text="white" border="t white" font="mono" class="text-xs flex-shrink-0">
    <span>[portfolio]</span>
    <span class="ml-2 opacity-50">cmds:{history.filter(h => h.type === 'input').length}</span>
    <span class="ml-auto opacity-50">{new Date().toLocaleTimeString()}</span>
  </div>
</div>
