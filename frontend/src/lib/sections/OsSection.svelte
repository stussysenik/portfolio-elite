<script lang="ts">

  interface Window {
    id: number
    title: string
    x: number
    y: number
    width: number
    height: number
    zIndex: number
  }

  interface Icon {
    label: string
    icon: string
    content?: string
  }

  let windows = $state<Window[]>([])
  let nextId = $state(0)
  let nextZ = $state(1)

  const icons: Icon[] = [
    { label: "README.txt", icon: "📄", content: "Welcome to Portfolio OS v1.0\n\nThis is a Windows 95-style desktop simulation.\n\nDouble-click icons to open windows.\nDrag windows by their title bars.\n\nBuilt with Svelte, UnoCSS, and Vanilla Extract." },
    { label: "My Computer", icon: "💻", content: "CPU: Brain v1.0\nRAM: 64GB Emotional\nStorage: Infinite Curiosity\nOS: Portfolio OS / Elixir" },
    { label: "Works", icon: "📁", content: "⟶ mymind.com clone\n⟶ iPod Emulator\n⟶ AR Face Filter\n⟶ Clean Writer\n⟶ @WAVELENGTH RADIO\n⟶ PH-213 Viz" },
    { label: "Recycle Bin", icon: "🗑️", content: "(Empty)\n\nOld ideas, failed experiments,\nand things best forgotten." },
  ]

  const openWindow = (icon: Icon) => {
    windows = [...windows, {
      id: nextId++,
      title: icon.label,
      x: 50 + (nextId * 30) % 300,
      y: 50 + (nextId * 30) % 200,
      width: 320,
      height: 240,
      zIndex: nextZ++,
    }]
  }

  const focusWindow = (id: number) => {
    windows = windows.map(w => ({ ...w, zIndex: w.id === id ? nextZ++ : w.zIndex }))
  }

  const closeWindow = (id: number) => {
    windows = windows.filter(w => w.id !== id)
  }

  let dragging = $state<{ id: number; ox: number; oy: number } | null>(null)

  const onMouseDown = (e: MouseEvent, id: number) => {
    const w = windows.find(w => w.id === id)
    if (!w) return
    dragging = { id, ox: e.clientX - w.x, oy: e.clientY - w.y }
    focusWindow(id)
  }

  const onMouseMove = (e: MouseEvent) => {
    if (!dragging) return
    windows = windows.map(w =>
      w.id === dragging!.id
        ? { ...w, x: e.clientX - dragging!.ox, y: e.clientY - dragging!.oy }
        : w
    )
  }

  const onMouseUp = () => { dragging = null }

  // Clock
  let time = $state("")
  $effect(() => {
    const tick = () => { time = new Date().toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" }) }
    tick()
    const i = setInterval(tick, 1000)
    return () => clearInterval(i)
  })
</script>

<svelte:window on:mousemove={onMouseMove} on:mouseup={onMouseUp} />

<div class="relative" style="height: 80vh; background: #008080">
  <!-- Desktop icons -->
  <div flex="~ col wrap" p="2" gap="1">
    {#each icons as icon}
      <button
        bg="transparent" border="none" text="white"
        flex="~ col" items="center" p="2"
        class="cursor-pointer w-20"
        ondblclick={() => openWindow(icon)}
      >
        <span text="4xl" mb="1">{icon.icon}</span>
        <span text="xs" font="mono" class="text-shadow">{icon.label}</span>
      </button>
    {/each}
  </div>

  <!-- Windows -->
  {#each windows.sort((a, b) => a.zIndex - b.zIndex) as w (w.id)}
    <div
      style="border:2px solid;border-color:#fff #808080 #808080 #fff;box-shadow:inset -1px -1px 0 #000,inset 1px 1px 0 #dfdfdf;background:#c0c0c0;position:absolute;left:{w.x}px;top:{w.y}px;width:{w.width}px;height:{w.height}px;z-index:{w.zIndex}"
      onmousedown={() => focusWindow(w.id)}
    >
      <div style="background:linear-gradient(90deg,#000080,#1084d0);color:#fff;font-size:12px;padding:2px 4px;display:flex;align-items:center;justify-content:space-between" onmousedown={(e) => onMouseDown(e, w.id)}>
        <span>{w.title}</span>
        <button style="border:2px solid;border-color:#fff #808080 #808080 #fff;background:#c0c0c0;font-family:monospace;font-size:11px;padding:0 4px;line-height:1;cursor:pointer"
          onclick={() => closeWindow(w.id)}>✕</button>
      </div>
      <div p="3" text="sm" font="mono" style="height: calc(100% - 24px); overflow-y: auto; white-space: pre-wrap">
        {icons.find(i => i.label === w.title)?.content || "No content."}
      </div>
    </div>
  {/each}

  <!-- Taskbar -->
  <div absolute="true" bottom="0" left="0" right="0" flex="~" items="center"
       bg="gray-300" p="1" style="border-top: 2px solid #FFFFFF">
    <button style="border:2px solid;border-color:#fff #808080 #808080 #fff;background:#c0c0c0;font-family:monospace;font-size:11px;padding:4px 8px;cursor:pointer">
      <span font="bold">Start</span>
    </button>
    <div flex="1" />
    {#each windows as w (w.id)}
      <button style="border:2px solid;border-color:#fff #808080 #808080 #fff;background:#c0c0c0;font-family:monospace;font-size:11px;padding:4px 8px;cursor:pointer" mx="0.5" onclick={() => focusWindow(w.id)}>
        {w.title.slice(0, 14)}
      </button>
    {/each}
    <div flex="1" />
    <div bg="gray-400" p="1" border="1 gray-600" text="xs" font="mono">
      {time}
    </div>
  </div>
</div>
