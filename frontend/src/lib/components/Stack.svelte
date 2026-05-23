<script lang="ts">
  interface Props {
    direction?: "vertical" | "horizontal"
    spacing?: "pa1" | "pa2" | "pa3" | "pa4" | "pa5" | "pa6"
    class?: string
    children?: import("svelte").Snippet
  }

  let { direction = "vertical", spacing = "pa3", class: extraClass = "", children }: Props = $props()

  const dirClass = direction === "vertical" ? "flex flex-column" : "flex flex-row"
  const stackClass = `${dirClass} ${spacing} ${extraClass}`
</script>

<div class={stackClass}>
  {#if children}
    {@render children()}
  {/if}
</div>
