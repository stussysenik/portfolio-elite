<script lang="ts">
  interface Props {
    type?: string
    border?: "top" | "bottom" | "none"
    class?: string
    children?: import("svelte").Snippet
  }

  let { type = "default", border = "none", class: extraClass = "", children }: Props = $props()

  const typeStyles: Record<string, string> = {
    hero: "py-12 lg:py-20",
    default: "py-10 lg:py-16",
    compact: "py-6 lg:py-10",
    flush: "py-0",
    terminal: "bg-ink text-ivory py-0 overflow-hidden",
  }

  const borderStyles: Record<string, string> = {
    top: "border-t border-border",
    bottom: "border-b border-border",
    none: "",
  }
</script>

<section class={`section-pad ${typeStyles[type] || typeStyles.default} ${borderStyles[border] || ""} ${extraClass}`}>
  {#if children}
    {@render children()}
  {/if}
</section>
