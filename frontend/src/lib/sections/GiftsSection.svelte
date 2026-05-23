<script lang="ts">
  import Section from "$lib/components/Section.svelte"
  import Markdown from "$lib/components/Markdown.svelte"

  // Import markdown content via Vite raw import
  import aboutRaw from "../../content/about.md?raw"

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
</script>

<svelte:head>
  <title>Contact | Stüssy Senik</title>
</svelte:head>

<Section type="gifts" border="none">
  <div class="content-max">
    <div class="max-w-2xl mx-auto">
      <!-- About the agency -->
      <div class="mb-16">
        <Markdown content={manifesto || aboutRaw} />
      </div>

      <!-- Contact CTA -->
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
