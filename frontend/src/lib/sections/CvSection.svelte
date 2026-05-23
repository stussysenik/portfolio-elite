<script lang="ts">
  import Section from "$lib/components/Section.svelte"
  import { card } from "$lib/cva"

  interface CvEntry {
    type: string
    title: string
    organization: string
    location?: string
    startDate?: string
    endDate?: string
    description?: string
    highlights?: string[]
    tools?: string[]
  }

  interface CvProfile {
    name: string
    jobTitle: string
    email?: string
    location?: string
    url?: string
    summary?: string
  }

  interface CvSection {
    name: string
    type: string
  }

  interface Props {
    profile: CvProfile
    entries: CvEntry[]
    sections: CvSection[]
  }

  let { profile, entries = [], sections = [] }: Props = $props()

  const grouped = $derived(
    entries.reduce(
      (acc, entry) => {
        const key = entry.type || "other"
        if (!acc[key]) acc[key] = []
        acc[key].push(entry)
        return acc
      },
      {} as Record<string, CvEntry[]>,
    ),
  )

  const sectionLabels: Record<string, string> = {
    experience: "Experience",
    education: "Education",
    speaking: "Speaking",
    writing: "Writing",
    recognition: "Recognition",
    service: "Service",
  }
</script>

<svelte:head>
  <title>About | Stüssy Senik</title>
</svelte:head>

<Section type="cv" border="none">
  <div class="content-max max-w-3xl">
    <h1 class="font-display text-4xl lg:text-5xl font-800 tracking-tight text-ink mb-6">
      About
    </h1>
    <p class="font-body text-lg text-muted mb-12 max-w-xl leading-relaxed">
      Stüssy Senik is an independent brands and design communication agency. We believe the most enduring work happens when design thinking and engineering rigor operate as a single practice.
    </p>

    {#each Object.entries(grouped) as [type, items]}
      <div class="mb-12">
        <h2 class="font-display text-xl font-700 text-ink mb-4">
          {sectionLabels[type] || type}
        </h2>
        <div class="space-y-px">
          {#each items as entry}
            <div class={card()}>
              <div class="flex flex-col sm:flex-row sm:justify-between sm:items-baseline gap-1 mb-2">
                <h3 class="font-display text-lg font-600 text-ink">{entry.title}</h3>
                <span class="font-mono text-xs text-muted-light whitespace-nowrap">
                  {entry.organization}
                  {#if entry.startDate}
                    <span class="mx-1">·</span>
                    {entry.startDate}
                    {#if entry.endDate}–{entry.endDate}{/if}
                  {/if}
                </span>
              </div>
              {#if entry.description}
                <p class="font-body text-sm text-muted leading-relaxed">{entry.description}</p>
              {/if}
              {#if entry.highlights && entry.highlights.length > 0}
                <ul class="mt-2 space-y-1 p-0 list-none">
                  {#each entry.highlights as h}
                    <li class="font-body text-sm text-muted before:content-['—'] before:mr-2 before:text-accent">{h}</li>
                  {/each}
                </ul>
              {/if}
              {#if entry.tools && entry.tools.length > 0}
                <div class="flex flex-wrap gap-1.5 mt-3">
                  {#each entry.tools as tool}
                    <span class="font-mono text-2xs tracking-wide uppercase text-muted-light border border-border px-2 py-0.5">{tool}</span>
                  {/each}
                </div>
              {/if}
            </div>
          {/each}
        </div>
      </div>
    {/each}
  </div>
</Section>
