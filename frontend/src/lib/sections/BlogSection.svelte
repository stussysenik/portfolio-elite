<script lang="ts">
  import Markdown from "$lib/components/Markdown.svelte"
  import { card, button } from "$lib/cva"

  interface PostItem {
    slug: string
    title: string
    date: string
    tags: string[]
    excerpt: string
    html: string
    readingTime: number
  }

  interface Props {
    posts: PostItem[]
    path?: string
  }

  let { posts = [], path = "/blog" }: Props = $props()

  import content from "../../../.tmp/content.json"

  const buildPosts: PostItem[] = $derived(
    content.posts.map((p) => ({
      slug: p.slug,
      title: p.title,
      date: p.date,
      tags: p.tags,
      excerpt: p.excerpt,
      html: p.html,
      readingTime: p.readingTime,
    })),
  )

  const allPosts = $derived.by(() => {
    const seen = new Set<string>()
    const result: PostItem[] = []

    for (const p of buildPosts) {
      seen.add(p.slug)
      result.push(p)
    }
    for (const p of posts) {
      if (!seen.has(p.slug)) {
        seen.add(p.slug)
        result.push(p)
      }
    }
    return result
  })

  const allTags = $derived.by(() => {
    const tags = new Set<string>()
    for (const p of allPosts) for (const tag of p.tags) tags.add(tag)
    return [...tags].sort()
  })

  let slug = $derived.by(() => {
    const segments = path.replace(/^\/blog\/?/, "")
    return segments || null
  })

  let selectedPost = $derived(slug ? allPosts.find((p) => p.slug === slug) ?? null : null)

  let activeTag = $state<string | null>(null)

  const filteredPosts = $derived(
    activeTag !== null
      ? allPosts.filter((p) => p.tags.includes(activeTag as string))
      : allPosts,
  )
</script>

<svelte:head>
  <title>
    {selectedPost ? `${selectedPost.title} | Stüssy Senik` : "Journal | Stüssy Senik"}
  </title>
</svelte:head>

<section class="section-pad py-10 lg:py-16 max-w-3xl">
  <div class="content-max">
    {#if selectedPost}
      <nav class="mb-12">
        <a
          href="/blog"
          class={button({ intent: "ghost", size: "sm" }) + " no-underline"}
          onclick={(e) => {
            e.preventDefault()
            history.pushState({}, "", "/blog")
            window.dispatchEvent(new PopStateEvent("popstate"))
          }}
        >
          ← Back to Journal
        </a>
      </nav>

      <article class="max-w-2xl mx-auto">
        <header class="mb-10">
          <time
            class="font-mono text-xs tracking-wide uppercase text-muted-light"
            datetime={selectedPost.date}
          >
            {new Date(selectedPost.date).toLocaleDateString("en-US", {
              year: "numeric",
              month: "long",
              day: "numeric",
            })}
            <span class="mx-2">·</span>
            {selectedPost.readingTime} min read
          </time>
          <h1
            class="font-display text-4xl lg:text-5xl font-800 leading-none tracking-tight text-ink mt-3"
          >
            {selectedPost.title}
          </h1>
          <div class="flex flex-wrap gap-2 mt-5">
            {#each selectedPost.tags as tag}
              <a
                href="/blog?tag={tag}"
                class="font-mono text-2xs tracking-wide uppercase text-muted-light border border-border px-2 py-0.5 no-underline hover:border-ink hover:text-ink transition-colors"
                onclick={(e) => {
                  e.preventDefault()
                  activeTag = tag
                  history.pushState({}, "", "/blog")
                  window.dispatchEvent(new PopStateEvent("popstate"))
                  slug = null
                }}
              >
                {tag}
              </a>
            {/each}
          </div>
        </header>

        <Markdown html={selectedPost.html} class="max-w-none" />
      </article>
    {:else}
      <div class="max-w-2xl">
        <h1
          class="font-display text-4xl lg:text-5xl font-800 leading-none tracking-tight text-ink mb-3"
        >
          Journal
        </h1>
        <p class="font-body text-lg text-muted mb-10">
          Essays on design engineering, brand strategy, and the craft of building things that
          last.
        </p>

        {#if allTags.length > 0}
          <nav class="flex flex-wrap gap-2 mb-10">
            <button
              class="font-mono text-2xs tracking-wide uppercase px-2 py-1 border transition-colors cursor-pointer bg-transparent {activeTag === null ? 'bg-ink text-ivory border-ink' : 'text-muted border-border hover:border-ink hover:text-ink'}"
              onclick={() => (activeTag = null)}
            >
              All
            </button>
            {#each allTags as tag}
              <button
                class="font-mono text-2xs tracking-wide uppercase px-2 py-1 border transition-colors cursor-pointer bg-transparent {activeTag === tag ? 'bg-ink text-ivory border-ink' : 'text-muted border-border hover:border-ink hover:text-ink'}"
                onclick={() => (activeTag = tag)}
              >
                {tag}
              </button>
            {/each}
          </nav>
        {/if}
      </div>

      <div class="max-w-2xl space-y-px">
        {#if filteredPosts.length === 0}
          <p class="font-body text-muted py-8">No posts yet. Check back soon.</p>
        {:else}
          {#each filteredPosts as post}
            <a
              href="/blog/{post.slug}"
              class={card({ interactive: true, size: "md" }) + " block no-underline"}
              onclick={(e) => {
                e.preventDefault()
                history.pushState({}, "", `/blog/${post.slug}`)
                window.dispatchEvent(new PopStateEvent("popstate"))
              }}
            >
              <div class="flex justify-between items-start gap-4">
                <div class="min-w-0">
                  <time
                    class="font-mono text-xs tracking-wide uppercase text-muted-light shrink-0"
                    datetime={post.date}
                  >
                    {post.date
                      ? new Date(post.date).toLocaleDateString("en-US", {
                          year: "numeric",
                          month: "short",
                          day: "numeric",
                        })
                      : ""}
                  </time>
                  <h2
                    class="font-display text-xl font-600 text-ink mt-1 group-hover:text-accent transition-colors"
                  >
                    {post.title}
                  </h2>
                  <p class="font-body text-muted mt-1 leading-relaxed">{post.excerpt}</p>
                  <div class="flex items-center gap-4 mt-3">
                    <div class="flex flex-wrap gap-1.5">
                      {#each post.tags as tag}
                        <span class="font-mono text-2xs tracking-wide uppercase text-muted-light"
                          >{tag}</span
                        >
                      {/each}
                    </div>
                    <span class="font-mono text-2xs text-muted-light"
                      >{post.readingTime} min read</span
                    >
                  </div>
                </div>
              </div>
            </a>
          {/each}
        {/if}
      </div>
    {/if}
  </div>
</section>
