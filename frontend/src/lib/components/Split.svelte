<script lang="ts">
  interface Props {
    ratio?: "halves" | "thirds-left" | "thirds-right" | "golden"
    class?: string
    left?: import("svelte").Snippet
    right?: import("svelte").Snippet
  }

  let { ratio = "halves", class: extraClass = "", left, right }: Props = $props()

  const ratioMap: Record<string, { left: string; right: string }> = {
    halves: { left: "w-100 w-50-ns", right: "w-100 w-50-ns" },
    "thirds-left": { left: "w-100 w-third-ns", right: "w-100 w-two-thirds-ns" },
    "thirds-right": { left: "w-100 w-two-thirds-ns", right: "w-100 w-third-ns" },
    golden: { left: "w-100 w-40-ns", right: "w-100 w-60-ns" },
  }

  const cols = $derived(ratioMap[ratio] || ratioMap.halves)
</script>

<div class={`flex flex-wrap ${extraClass}`}>
  <div class={`${cols.left} pa2`}>
    {#if left}
      {@render left()}
    {/if}
  </div>
  <div class={`${cols.right} pa2`}>
    {#if right}
      {@render right()}
    {/if}
  </div>
</div>
