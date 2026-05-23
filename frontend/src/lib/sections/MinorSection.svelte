<script lang="ts">
  import { text } from "$lib/cva"
  import Section from "$lib/components/Section.svelte"

  interface Props {
    items: { category: string; text: string; year?: number; note?: string }[]
  }

  let { items = [] }: Props = $props()

  const emojis: Record<string, string> = {
    lost: "🔮",
    broken: "💔",
    learned: "📖",
    overrated: "📉",
    underrated: "📈",
    confused: "🤔",
  }

  const grouped = $derived.by(() => {
    const g: Record<string, { emoji: string; items: typeof items }> = {}
    for (const item of items) {
      if (!g[item.category]) {
        g[item.category] = { emoji: emojis[item.category] || "•", items: [] }
      }
      g[item.category].items.push(item)
    }
    return g
  })

  let expanded = $state<Record<string, boolean>>({})
  const toggle = (cat: string) => (expanded[cat] = !expanded[cat])
</script>

<Section type="minor" border="top">
  <div class="mb4">
    <span class="f7 fw6 ttu tracked o-50">The Little Things</span>
    <h2 class={text({ size: "xl", weight: "bold" }) + " mt1 mb0"}>Minor</h2>
    <p class={text({ size: "sm" }) + " o-50"}>Lists, inventories, and things that do not need to be monumental.</p>
  </div>

  <div class="flex flex-wrap gap-2">
    {#each Object.entries(grouped) as [category, group]}
      <div class="w-100 w-50-ns w-third-l">
        <button
          class="w-100 ba b--black br0 pa3 bg-transparent pointer dim text-align-left flex justify-between items-center"
          onclick={() => toggle(category)}
          aria-expanded={expanded[category] || false}
        >
          <span>
            <span class="f4 mr2">{group.emoji}</span>
            <span class="f5 fw6 ttc">{category}</span>
          </span>
          <span class="ba b--black br0 pa1 f7">{group.items.length}</span>
        </button>

        {#if expanded[category]}
          <div class="ba b--black br0 bt-0 pa3">
            <ul class="list pl0 ma0">
              {#each group.items as item, i}
                <li class="flex items-baseline gap-2 pv1 bb b--black-10" style="animation-delay: {i * 50}ms">
                  <span class="f7 o-30 flex-shrink-0">→</span>
                  <span class="f6">{item.text}</span>
                  {#if item.year}
                    <span class="f7 o-30 flex-shrink-0 ml-auto">{item.year}</span>
                  {/if}
                </li>
              {/each}
            </ul>
          </div>
        {/if}
      </div>
    {/each}
  </div>
</Section>
