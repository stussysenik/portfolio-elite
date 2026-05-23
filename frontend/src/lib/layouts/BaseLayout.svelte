<script lang="ts">
  let { children, nav }: {
    children?: import("svelte").Snippet
    nav?: import("svelte").Snippet
  } = $props()
</script>

<div class="flex flex-col lg:flex-row min-h-screen bg-ivory">
  <!-- Desktop sidebar -->
  <div class="hidden lg:block">
    {#if nav}{@render nav()}{/if}
  </div>

  <!-- Mobile top bar -->
  <div class="lg:hidden flex items-center justify-between px-4 py-3 border-b border-border bg-ivory sticky top-0 z-40">
    <a href="/" class="no-underline">
      <span class="font-display text-lg font-700 tracking-tight">Stüssy<span class="text-accent">Senik</span></span>
    </a>
    <span class="font-mono text-2xs text-muted">NYC</span>
  </div>

  <!-- Main content -->
  <main class="flex-1 min-h-screen pb-16 lg:pb-0">
    {#if children}
      {@render children()}
    {/if}
  </main>

  <!-- Mobile bottom nav -->
  <div class="lg:hidden fixed bottom-0 left-0 right-0 bg-ivory border-t border-border z-40 no-print">
    <div class="flex justify-around px-2 py-2">
      <a href="/" class="font-body text-xs text-muted no-underline px-2 py-1">Home</a>
      <a href="/works" class="font-body text-xs text-muted no-underline px-2 py-1">Work</a>
      <a href="/blog" class="font-body text-xs text-muted no-underline px-2 py-1">Journal</a>
      <a href="/cv" class="font-body text-xs text-muted no-underline px-2 py-1">About</a>
      <a href="/gifts" class="font-body text-xs text-muted no-underline px-2 py-1">Contact</a>
    </div>
  </div>
</div>
