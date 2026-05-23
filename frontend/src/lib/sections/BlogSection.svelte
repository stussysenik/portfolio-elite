<script lang="ts">
  import Section from "$lib/components/Section.svelte"
  import Markdown from "$lib/components/Markdown.svelte"
  import { card, button } from "$lib/cva"

  // Import blog posts as raw markdown
  import designEngRaw from "../../content/on-design-engineering.md?raw"
  import boringTechRaw from "../../content/boring-technology.md?raw"

  interface BlogPost {
    slug: string
    title: string
    excerpt: string
    publishedAt: string
    tags: string[]
    coverImage?: string
    content?: string
  }

  interface Props {
    posts: BlogPost[]
  }

  let { posts = [] }: Props = $props()

  const allPosts = $derived([
    {
      slug: "on-design-engineering",
      title: "On Design Engineering",
      excerpt: "A discipline that doesn't quite exist yet — and that's precisely the point.",
      publishedAt: "2026-05-15",
      tags: ["design-engineering", "philosophy"],
      content: designEngRaw,
    },
    {
      slug: "boring-technology",
      title: "The Case for Boring Technology",
      excerpt: "Choose the tool that's most likely to still work in ten years — not the one that's trending this week.",
      publishedAt: "2026-04-28",
      tags: ["engineering", "strategy"],
      content: boringTechRaw,
    },
    ...posts,
  ])

  let selectedPost = $state<string | null>(null)
</script>

<svelte:head>
  <title>Journal | Stüssy Senik</title>
</svelte:head>

<Section type="blog" border="none">
  <div class="content-max">
    {#if selectedPost}
      {@const post = allPosts.find((p) => p.slug === selectedPost)}
      {#if post}
        <button
          class="font-mono text-xs tracking-wide uppercase text-muted mb-8 hover:text-accent transition-colors bg-transparent border-none cursor-pointer px-0"
          onclick={() => (selectedPost = null)}
        >
          ← Back to Journal
        </button>
        <article class="max-w-2xl">
          <header class="mb-8">
            <time class="font-mono text-xs tracking-wide uppercase text-muted-light" datetime={post.publishedAt}>
              {new Date(post.publishedAt).toLocaleDateString("en-US", {
                year: "numeric",
                month: "long",
                day: "numeric",
              })}
            </time>
            <h1 class="font-display text-4xl lg:text-5xl font-800 tracking-tight text-ink mt-2">
              {post.title}
            </h1>
            <div class="flex flex-wrap gap-2 mt-4">
              {#each post.tags as tag}
                <span class="font-mono text-2xs tracking-wide uppercase text-muted-light border border-border px-2 py-0.5">{tag}</span>
              {/each}
            </div>
          </header>
          <Markdown content={post.content || ""} />
        </article>
      {/if}
    {:else}
      <h1 class="font-display text-4xl lg:text-5xl font-800 tracking-tight text-ink mb-2">
        Journal
      </h1>
      <p class="font-body text-lg text-muted mb-10 max-w-xl">
        Essays on design engineering, brand strategy, and the craft of building things that last.
      </p>

      <div class="space-y-px">
        {#each allPosts as post}
          <button
            class={card({ interactive: true }) + " w-full text-left block bg-transparent border-none cursor-pointer"}
            onclick={() => (selectedPost = post.slug)}
          >
            <time class="font-mono text-xs tracking-wide uppercase text-muted-light" datetime={post.publishedAt}>
              {new Date(post.publishedAt).toLocaleDateString("en-US", {
                year: "numeric",
                month: "long",
                day: "numeric",
              })}
            </time>
            <h2 class="font-display text-xl font-600 text-ink mt-1">
              {post.title}
            </h2>
            <p class="font-body text-muted mt-1 leading-relaxed">
              {post.excerpt}
            </p>
            <div class="flex flex-wrap gap-2 mt-3">
              {#each post.tags as tag}
                <span class="font-mono text-2xs tracking-wide uppercase text-muted-light">{tag}</span>
              {/each}
            </div>
          </button>
        {/each}
      </div>
    {/if}
  </div>
</Section>
