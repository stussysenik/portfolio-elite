<script lang="ts">
  import Section from "$lib/components/Section.svelte"
  import type { HeroData, WorkEntry } from "$lib/effect/schemas"

  interface Props {
    data: HeroData
    recentWorks?: WorkEntry[]
    featuredWorks?: WorkEntry[]
  }

  let { data, recentWorks = [], featuredWorks = [] }: Props = $props()
</script>

<Section type="hero" border="none">
  <div class="content-max">
    <!-- Eyebrow -->
    <p class="font-mono text-xs tracking-widest uppercase text-accent mb-6">
      Brands & Design Communication
    </p>

    <!-- Agency name block -->
    <div class="mb-8">
      <h1 class="font-display text-4xl lg:text-5xl font-800 tracking-tight leading-none text-ink">
        {data.name}
      </h1>
      <p class="font-body text-xl lg:text-2xl text-muted font-300 mt-3 max-w-xl leading-relaxed">
        {data.tagline}
      </p>
    </div>

    <!-- Bio / manifesto -->
    <p class="font-body text-lg text-ink max-w-2xl leading-relaxed mb-10">
      {data.bio}
    </p>

    <!-- Status chips -->
    <div class="flex flex-row flex-wrap items-center gap-3 mb-12">
      <span class="font-mono text-xs tracking-wide uppercase text-ink border border-border px-3 py-1.5">
        {data.location || "NYC"}
      </span>
      <span class="font-mono text-xs tracking-wide uppercase bg-accent text-ivory px-3 py-1.5">
        {data.available ? "Available" : "Booked"}
      </span>
    </div>

    <!-- Featured work -->
    {#if featuredWorks.length > 0}
      <div class="border-t border-border pt-10">
        <h2 class="font-mono text-xs tracking-widest uppercase text-muted mb-6">Selected Work</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-px bg-border">
          {#each featuredWorks.slice(0, 3) as work}
            <a href="/works/{work.id}" class="block bg-ivory p-5 no-underline group hover:bg-paper transition-colors">
              <span class="font-display text-lg font-600 text-ink block mb-1 group-hover:text-accent transition-colors">
                {work.title}
              </span>
              <span class="font-body text-sm text-muted">
                {work.category || "Project"}
                {#if work.year}<span class="mx-1">·</span>{work.year}{/if}
              </span>
              {#if work.description}
                <p class="font-body text-sm text-muted mt-2 leading-relaxed line-clamp-2">
                  {work.description}
                </p>
              {/if}
            </a>
          {/each}
        </div>
        <div class="mt-6">
          <a href="/works" class="font-mono text-xs tracking-wide uppercase text-accent no-underline hover:opacity-70 transition-opacity">
            View all work →
          </a>
        </div>
      </div>
    {:else}
      <div class="border-t border-border pt-10">
        <p class="font-body text-muted text-sm">Loading selected work...</p>
      </div>
    {/if}

    <!-- Social links -->
    {#if data.socialLinks.length > 0}
      <div class="flex flex-row flex-wrap gap-4 mt-10">
        {#each data.socialLinks as link}
          <a href={link.url} target="_blank" rel="noopener" class="font-mono text-xs tracking-wide uppercase text-muted no-underline hover:text-accent transition-colors">
            {link.label} ↗
          </a>
        {/each}
      </div>
    {/if}
  </div>
</Section>
