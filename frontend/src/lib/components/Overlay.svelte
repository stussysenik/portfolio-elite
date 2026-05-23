<script lang="ts">
  interface Props {
    zIndex?: number
    class?: string
    base?: import("svelte").Snippet
    overlay?: import("svelte").Snippet
  }

  let { zIndex = 1, class: extraClass = "", base, overlay }: Props = $props()
</script>

<div class={`relative ${extraClass}`}>
  <div class="relative w-100 h-100">
    {#if base}
      {@render base()}
    {/if}
  </div>
  <div class="absolute absolute--fill" style={`z-index: ${zIndex}`}>
    {#if overlay}
      {@render overlay()}
    {/if}
  </div>
</div>
