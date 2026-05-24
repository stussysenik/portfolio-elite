<script lang="ts">
  interface Props {
    html: string
    class?: string
  }

  let { html, class: extraClass = "" }: Props = $props()
</script>

<div class={`prose-ink ${extraClass}`}>{@html html}</div>
