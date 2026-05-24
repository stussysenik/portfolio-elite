<script lang="ts">
  import Section from "$lib/components/Section.svelte"
  import Markdown from "$lib/components/Markdown.svelte"
  import content from "../../../.tmp/content.json"

  interface Props {
    title?: string
    manifesto?: string
    callToAction?: string
    email?: string
  }

  let {
    title = "Contact",
    manifesto,
    callToAction = "Start a conversation",
    email = "hello@stussysenik.com",
  }: Props = $props()

  const aboutHtml = content.pages?.about?.html || ""
</script>

<svelte:head>
  <title>Contact | Stüssy Senik</title>
</svelte:head>

<Section type="gifts" border="none">
  <div class="content-max">
    <div class="max-w-2xl mx-auto">
      <div class="mb-16">
        {#if manifesto}
          <Markdown html={manifesto} class="max-w-none" />
        {:else}
          <Markdown html={aboutHtml} class="max-w-none" />
        {/if}
      </div>

      <div class="border-t border-border pt-10 text-center">
        <h2 class="font-display text-3xl font-700 text-ink mb-4">
          {title}
        </h2>
        <p class="font-body text-lg text-muted mb-8 max-w-md mx-auto leading-relaxed">
          {callToAction}. We typically respond within 24 hours.
        </p>
        <a
          href="mailto:{email}"
          class="font-mono text-sm tracking-wide uppercase bg-accent text-ivory no-underline px-8 py-4 inline-block hover:bg-ink transition-colors"
        >
          {email} ↗
        </a>
      </div>
    </div>
  </div>
</Section>
