<script lang="ts">
  import { text } from "$lib/cva"
  import Section from "$lib/components/Section.svelte"
  import Grid from "$lib/components/Grid.svelte"

  interface LabEntry {
    title: string
    slug: string
    description: string
    status: "stable" | "beta" | "experimental" | "archived"
    date: string
    tags: string[]
    memoryBudget?: number
    entryPoint?: string
  }

  interface Props {
    labs: LabEntry[]
  }

  let { labs = [] }: Props = $props()

  const statusLabel: Record<string, string> = {
    stable: "STABLE",
    beta: "BETA",
    experimental: "EXP",
    archived: "ARCHIVED",
  }
</script>

<Section type="labs" border="top">
  <div class="mb4">
    <span class="f7 fw6 ttu tracked o-50">Experiments & Labs</span>
    <h2 class={text({ size: "xl", weight: "bold" }) + " mt1 mb0"}>Labs</h2>
    <p class={text({ size: "sm" }) + " o-50"}>WebGPU, WASM, low-level graphics experiments</p>
  </div>

  {#if labs.length === 0}
    <div class="pa4 ba b--black br0 tc o-30 f5">No experiments yet.</div>
  {:else}
    <Grid columns={3} gap="pa2" items={labs}>
      {#snippet children(lab: LabEntry, _idx: number)}
        <a href="/labs/{lab.slug}" class="db no-underline black ba b--black br0 dim pa3 h-100">
          <div class="flex items-center gap-2 mb2">
            <span class={`f7 pa1 ba b--black br0 ${lab.status === 'stable' ? 'bg-black white' : ''}`}>
              {statusLabel[lab.status] || "???"}
            </span>
            <span class="f7 o-50">{lab.date}</span>
          </div>
          <span class="f5 fw7 db mb1">{lab.title}</span>
          <p class={text({ size: "xs" }) + " o-50 mb2"}>{lab.description}</p>
          <div class="flex flex-wrap gap-1 mb2">
            {#each lab.tags as tag}
              <span class="ba b--black bw1 pa1 f7">{tag}</span>
            {/each}
          </div>
          {#if lab.memoryBudget}
            <span class="f7 o-30">{lab.memoryBudget}MB budget</span>
          {/if}
          <div class="mt2 f7 fw6 ttu tracked">ENTER →</div>
        </a>
      {/snippet}
    </Grid>
  {/if}
</Section>
