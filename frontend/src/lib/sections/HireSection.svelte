<script lang="ts">
  import Section from "$lib/components/Section.svelte"

  interface Props {
    title?: string
    callToAction?: string
    email?: string
  }

  let { title = "Hire Us", callToAction = "Start a conversation", email = "hello@stussysenik.com" }: Props = $props()

  const services = [
    {
      title: "Brand Identity",
      description: "Naming, positioning, visual systems, voice and tone guidelines. We create identities that scale from a single mark to a global presence.",
      deliverables: ["Brand strategy", "Visual identity", "Voice & tone", "Design systems", "Brand guidelines"],
    },
    {
      title: "Digital Products",
      description: "Websites, applications, tools, and platforms designed and engineered to production. No handoffs, no compromise between design and code.",
      deliverables: ["Web applications", "Design tools", "Design systems", "Component libraries", "Performance optimization"],
    },
    {
      title: "Communication Design",
      description: "Editorial, campaigns, content architecture, and narrative systems that make complex ideas clear and compelling.",
      deliverables: ["Editorial design", "Content strategy", "Campaigns", "Information architecture", "Data visualization"],
    },
    {
      title: "Design Engineering",
      description: "Custom tooling, generative systems, compiler-level design enforcement, and computational approaches to identity.",
      deliverables: ["Design tooling", "Generative systems", "Token architecture", "Compiler plugins", "Process automation"],
    },
  ]

  const process = [
    { step: "01", title: "Discover", description: "Immersion in your business, audience, and competitive landscape" },
    { step: "02", title: "Define", description: "Strategy, positioning, and creative direction" },
    { step: "03", title: "Design", description: "Iterative exploration, prototyping, and refinement" },
    { step: "04", title: "Engineer", description: "Production implementation with obsessive attention to detail" },
    { step: "05", title: "Launch", description: "Ship, measure, and iterate based on real-world performance" },
  ]
</script>

<svelte:head>
  <title>Services | Stüssy Senik</title>
</svelte:head>

<Section type="hire" border="none">
  <div class="content-max">
    <h1 class="font-display text-4xl lg:text-5xl font-800 tracking-tight text-ink mb-2">
      {title}
    </h1>
    <p class="font-body text-lg text-muted mb-12 max-w-xl leading-relaxed">
      We partner with visionary companies to create brands and products that endure. Every engagement is bespoke — no templates, no playbooks, no assembly line.
    </p>

    <!-- Services grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-px bg-border mb-16">
      {#each services as service}
        <div class="bg-ivory p-6 lg:p-8">
          <h2 class="font-display text-xl font-700 text-ink mb-2">{service.title}</h2>
          <p class="font-body text-sm text-muted mb-4 leading-relaxed">{service.description}</p>
          <ul class="list-none p-0 m-0">
            {#each service.deliverables as d}
              <li class="font-mono text-2xs tracking-wide uppercase text-muted-light mb-1.5 before:content-['—'] before:mr-2 before:text-accent">{d}</li>
            {/each}
          </ul>
        </div>
      {/each}
    </div>

    <!-- Process -->
    <h2 class="font-display text-2xl font-700 text-ink mb-6">How we work</h2>
    <div class="flex flex-col gap-px bg-border mb-16">
      {#each process as p, i}
        <div class="bg-ivory p-5 flex items-start gap-5">
          <span class="font-mono text-lg text-accent font-500 flex-shrink-0 w-8">{p.step}</span>
          <div class="flex-1">
            <h3 class="font-display text-lg font-600 text-ink">{p.title}</h3>
            <p class="font-body text-sm text-muted">{p.description}</p>
          </div>
        </div>
      {/each}
    </div>

    <!-- CTA -->
    <div class="border-t border-border pt-10 text-center">
      <h2 class="font-display text-2xl font-700 text-ink mb-3">Ready to start?</h2>
      <p class="font-body text-muted mb-6 max-w-md mx-auto">
        {callToAction}. Tell us about your project and we'll set up a call.
      </p>
      <a
        href="mailto:{email}"
        class="font-mono text-sm tracking-wide uppercase bg-accent text-ivory no-underline px-8 py-4 inline-block hover:bg-ink transition-colors"
      >
        {email} ↗
      </a>
    </div>
  </div>
</Section>
