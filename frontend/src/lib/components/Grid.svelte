<script lang="ts">
  import { gridItem } from "$lib/cva"

  interface Props {
    columns?: number
    gap?: string
    items: any[]
    class?: string
    children?: import("svelte").Snippet<[any, number]>
  }

  let { columns = 3, gap = "pa2", items = [], class: extraClass = "", children }: Props = $props()

  const colClass = $derived(gridItem({ cols: columns as 1 | 2 | 3 | 4 }))
</script>

<div class={`flex flex-wrap ${gap} ${extraClass}`}>
  {#each items as item, idx}
    <div class={colClass}>
      {#if children}
        {@render children(item, idx)}
      {/if}
    </div>
  {/each}
</div>
