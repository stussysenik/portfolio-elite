<script lang="ts">
  import { section as cvaSection } from "$lib/cva"

  interface Props {
    type?: string
    border?: "top" | "bottom" | "both" | "none"
    class?: string
    children?: import("svelte").Snippet
  }

  let {
    type = "minimal",
    border = "none",
    class: extraClass = "",
    children,
  }: Props = $props()
</script>

<section
  class={cvaSection({
    type: type as any,
    border: border as any,
  }) + " " + extraClass}
>
  {#if children}
    {@render children()}
  {/if}
</section>
