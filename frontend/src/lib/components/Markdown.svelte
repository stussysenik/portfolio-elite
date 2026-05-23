<script lang="ts">
  import { marked } from "marked"

  interface Props {
    content: string
    class?: string
  }

  let { content, class: extraClass = "" }: Props = $props()

  let html = $derived(marked.parse(content, { async: false }) as string)
</script>

<div class={`prose prose-ink max-w-none font-body ${extraClass}`}>
  {@html html}
</div>

<style>
  .prose-ink {
    color: oklch(0.12 0.01 95);
  }
  .prose-ink :global(h1),
  .prose-ink :global(h2),
  .prose-ink :global(h3) {
    font-family: 'Bricolage Grotesque', system-ui, sans-serif;
  }
  .prose-ink :global(h1) { font-size: 2.25rem; font-weight: 800; margin-bottom: 1.5rem; }
  .prose-ink :global(h2) { font-size: 1.75rem; font-weight: 700; margin-top: 2.5rem; margin-bottom: 1rem; }
  .prose-ink :global(h3) { font-size: 1.25rem; font-weight: 600; margin-top: 2rem; margin-bottom: 0.75rem; }
  .prose-ink :global(p) { margin-bottom: 1.25rem; line-height: 1.7; }
  .prose-ink :global(a) { color: oklch(0.52 0.18 22); }
  .prose-ink :global(blockquote) {
    border-left: 2px solid oklch(0.52 0.18 22);
    padding-left: 1.5rem;
    margin-left: 0;
    color: oklch(0.5 0.01 95);
    font-style: italic;
  }
  .prose-ink :global(code) {
    font-family: 'JetBrains Mono', 'Fira Code', monospace;
    font-size: 0.875em;
    background: oklch(0.96 0.003 95);
    padding: 0.15em 0.35em;
    border-radius: 0;
  }
  .prose-ink :global(pre) {
    background: oklch(0.12 0.01 95);
    color: oklch(0.985 0.003 95);
    padding: 1.25rem;
    overflow-x: auto;
    font-size: 0.875rem;
    margin-bottom: 1.5rem;
  }
  .prose-ink :global(pre code) {
    background: none;
    padding: 0;
    color: inherit;
  }
  .prose-ink :global(ul), .prose-ink :global(ol) {
    margin-bottom: 1.25rem;
    padding-left: 1.5rem;
  }
  .prose-ink :global(li) { margin-bottom: 0.5rem; }
  .prose-ink :global(hr) {
    border: none;
    border-top: 1px solid oklch(0.88 0.005 95);
    margin: 2rem 0;
  }
</style>
