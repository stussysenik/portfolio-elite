<script lang="ts">
  interface Props {
    entries?: { title: string; authors?: string; venue?: string; year?: number; description?: string; thumbnailUrl?: string; paperUrl?: string; codeUrl?: string; demoUrl?: string; muxPlaybackId?: string }[]
  }

  let { entries = [] }: Props = $props()
</script>

<div section-talks>
  <div mb="4">
    <span text="xs" font="mono" tracking="wide" uppercase class="opacity-50">Re:mix Research</span>
    <h2 text="2xl" font="bold" mt="1" mb="0">Academia</h2>
    <p text="sm" class="opacity-50" mt="1">Rebuilding landmark papers and extending them through code, motion, and visual systems.</p>
  </div>

  {#if entries.length === 0}
    <div p="4" border="~ black" rounded="0" text="center" class="opacity-30">No entries yet.</div>
  {:else}
    <div flex="~ col" gap="4">
      {#each entries as entry}
        <div border="~ black" rounded="0" p="4" flex="~ col sm:row" gap="4">
          <!-- Thumbnail -->
          <div class="w-full sm:w-1/3" flex="shrink-0">
            {#if entry.muxPlaybackId}
              <div bg="black" flex="~" items="center" justify="center" class="aspect-ratio--16x9">
                  <span text="white" class="text-2xl">▶</span>
              </div>
            {:else if entry.thumbnailUrl}
              <img src={entry.thumbnailUrl} alt={entry.title} class="w-full aspect-ratio--16x9 object-cover" border="~ black" loading="lazy" />
            {:else}
              <div bg="gray-100" flex="~" items="center" justify="center" class="aspect-ratio--16x9" border="~ black">
                <span text="4xl" class="opacity-10">P</span>
              </div>
            {/if}
          </div>

          <!-- Details -->
          <div flex="1">
            <a href={entry.paperUrl || "#"} text="lg" font="bold" border="b black" class="no-underline hover:bg-black hover:text-white">
              {entry.title}
            </a>
            <p text="sm" mt="1" class="opacity-50">
              {entry.authors || "Stussy Senik (re-implementation)"}
              {#if entry.venue} · {entry.venue}{/if}
              {#if entry.year} · {entry.year}{/if}
            </p>
            {#if entry.description}
              <p text="body" mt="2" class="opacity-70">{entry.description}</p>
            {/if}

            <div flex="~ wrap" gap="2" mt="3">
              {#if entry.paperUrl}
                <a href={entry.paperUrl} target="_blank" rel="noopener" border="~ black" p="1" text="xs" font="mono" class="no-underline hover:bg-black hover:text-white">PAPER ↗</a>
              {/if}
              {#if entry.codeUrl}
                <a href={entry.codeUrl} target="_blank" rel="noopener" border="~ black" p="1" text="xs" font="mono" class="no-underline hover:bg-black hover:text-white">CODE ↗</a>
              {/if}
              {#if entry.demoUrl}
                <a href={entry.demoUrl} target="_blank" rel="noopener" border="~ black" p="1" text="xs" font="mono" class="no-underline hover:bg-black hover:text-white">DEMO ↗</a>
              {/if}
            </div>
          </div>
        </div>
      {/each}
    </div>
  {/if}
</div>
