<script lang="ts">
  interface Props {
    talks: { title: string; entryType: "talk" | "interview"; year?: number; month?: number; links?: { label: string; url: string }[]; description?: string; featured?: string }[]
  }

  let { talks = [] }: Props = $props()

  const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]

  const sorted = $derived([...talks].sort((a, b) => (b.year || 0) - (a.year || 0) || (b.month || 0) - (a.month || 0)))
  const talkEntries = $derived(sorted.filter((t) => t.entryType === "talk"))
  const interviewEntries = $derived(sorted.filter((t) => t.entryType === "interview"))
</script>

<div section-talks>
  <div mb="4">
    <span text="xs" font="mono" tracking="wide" uppercase class="opacity-50">Speaking</span>
    <h2 text="2xl" font="bold" mt="1" mb="0">Talks & Interviews</h2>
  </div>

  <div flex="~ col lg:row" gap="4">
    <!-- Talks -->
    <div class="w-full lg:w-1/2">
      <h3 text="lg" font="bold" border="b black" pb="2" mb="3">
        Talks <span text="xs" font="mono" class="opacity-30">[{talkEntries.length}]</span>
      </h3>
      {#each talkEntries as talk}
        <div p="y-2" border="b black-10">
          <span text="xs" font="mono" class="opacity-40">{months[(talk.month || 1) - 1]} {(talk.year || "").toString().slice(-2)}</span>
          <span text="body" font="bold" block>{talk.title}</span>
          {#if talk.links}
            <div flex="~ wrap" gap="1" mt="1">
              {#each talk.links as link}
                <a href={link.url} target="_blank" rel="noopener" border="b black" text="xs" font="mono" class="no-underline hover:bg-black hover:text-white">{link.label} ↗</a>
              {/each}
            </div>
          {/if}
        </div>
      {/each}
    </div>

    <!-- Interviews -->
    <div class="w-full lg:w-1/2">
      <h3 text="lg" font="bold" border="b black" pb="2" mb="3">
        Interviews <span text="xs" font="mono" class="opacity-30">[{interviewEntries.length}]</span>
      </h3>
      {#each interviewEntries as interview}
        <div p="y-2" border="b black-10">
          <span text="xs" font="mono" class="opacity-40">{months[(interview.month || 1) - 1]} {(interview.year || "").toString().slice(-2)}</span>
          <span text="body" font="bold" block>{interview.title}</span>
          {#if interview.links}
            <div flex="~ wrap" gap="1" mt="1">
              {#each interview.links as link}
                <a href={link.url} target="_blank" rel="noopener" border="b black" text="xs" font="mono" class="no-underline hover:bg-black hover:text-white">{link.label} ↗</a>
              {/each}
            </div>
          {/if}
        </div>
      {/each}
    </div>
  </div>
</div>
