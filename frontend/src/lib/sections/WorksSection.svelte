<script lang="ts">
  import Section from "$lib/components/Section.svelte"
  import { card, button } from "$lib/cva"

  interface WorkEntry {
    id: string
    title: string
    url?: string
    category?: string
    description?: string
    year?: string | number
    tools?: string[]
    preview?: string
    previewMode?: "static" | "video"
  }

  interface Props {
    works?: WorkEntry[]
  }

  let { works = [] }: Props = $props()

  const categories = $derived([...new Set(works.map((w) => w.category || "Uncategorized"))])
  let activeCategory = $state<string | null>(null)

  const filteredWorks = $derived(
    activeCategory ? works.filter((w) => (w.category || "Uncategorized") === activeCategory) : works,
  )
</script>

<svelte:head>
  <title>Work | Stüssy Senik</title>
</svelte:head>

<Section type="works" border="none">
  <div class="content-max">
    <h1 class="font-display text-4xl lg:text-5xl font-800 tracking-tight text-ink mb-2">
      Selected Work
    </h1>
    <p class="font-body text-lg text-muted mb-8 max-w-xl">
      Brand identity, digital products, and communication systems for culture-defining companies.
    </p>

    <!-- Category filter -->
    {#if categories.length > 1}
      <div class="flex flex-wrap gap-2 mb-10">
        <button
          class="font-mono text-xs tracking-wide uppercase px-3 py-1.5 border transition-colors cursor-pointer"
          class:bg-ink={activeCategory === null}
          class:text-ivory={activeCategory === null}
          class:border-ink={activeCategory === null}
          class:bg-transparent={activeCategory !== null}
          class:text-muted={activeCategory !== null}
          class:border-border={activeCategory !== null}
          onclick={() => (activeCategory = null)}
        >
          All
        </button>
        {#each categories as cat}
          <button
            class="font-mono text-xs tracking-wide uppercase px-3 py-1.5 border transition-colors cursor-pointer"
            class:bg-ink={activeCategory === cat}
            class:text-ivory={activeCategory === cat}
            class:border-ink={activeCategory === cat}
            class:bg-transparent={activeCategory !== cat}
            class:text-muted={activeCategory !== cat}
            class:border-border={activeCategory !== cat}
            onclick={() => (activeCategory = cat)}
          >
            {cat}
          </button>
        {/each}
      </div>
    {/if}

    <!-- Work grid -->
    {#if filteredWorks.length > 0}
      <div class="grid grid-cols-1 md:grid-cols-2 gap-px bg-border">
        {#each filteredWorks as work}
          <div class={card() + " group"}>
            <div class="mb-3">
              <span class="font-mono text-2xs tracking-wide uppercase text-muted-light">
                {work.category || "Project"}
                {#if work.year}<span class="mx-1">·</span>{work.year}{/if}
              </span>
            </div>
            <h2 class="font-display text-xl font-600 text-ink group-hover:text-accent transition-colors">
              {work.title}
            </h2>
            {#if work.description}
              <p class="font-body text-sm text-muted mt-2 leading-relaxed">
                {work.description}
              </p>
            {/if}
            {#if work.tools && work.tools.length > 0}
              <div class="flex flex-wrap gap-1.5 mt-4">
                {#each work.tools as tool}
                  <span class="font-mono text-2xs tracking-wide uppercase text-muted-light border border-border px-2 py-0.5">{tool}</span>
                {/each}
              </div>
            {/if}
            {#if work.url}
              <a
                href={work.url}
                target="_blank"
                rel="noopener"
                class={button({ intent: "ghost", size: "sm" }) + " mt-4"}
              >
                Visit ↗
              </a>
            {/if}
          </div>
        {/each}
      </div>
    {:else}
      <div class={card({ intent: "muted" }) + " text-center py-16"}>
        <p class="font-body text-muted">No work entries found{activeCategory ? ` in ${activeCategory}` : ""}.</p>
      </div>
    {/if}
  </div>
</Section>
