<script lang="ts">

  interface Item {
    _id: string
    title: string
    thumbnailUrl?: string
    fullUrl?: string
    year?: number
    category?: string[]
    description?: string
    muxPlaybackId?: string
  }

  interface Props {
    items: Item[]
  }

  let { items = [] }: Props = $props()

  let activeCategory = $state("all")
  let selectedItem = $state<Item | null>(null)

  const categories = $derived(["all", ...new Set(items.flatMap((i) => i.category || []))])

  const filtered = $derived(activeCategory === "all"
    ? items
    : items.filter((i) => i.category?.includes(activeCategory)))

  const openItem = (item: Item) => { selectedItem = item }
  const closeItem = () => { selectedItem = null }

  const handleKeydown = (e: KeyboardEvent) => {
    if (e.key === "Escape") closeItem()
  }
</script>

<svelte:window onkeydown={handleKeydown} />

<div section-gallery>
  <div mb="4">
    <span text="xs" font="mono" tracking="wide" uppercase class="opacity-50">Visual Archive</span>
    <h2 text="2xl" font="bold" mt="1" mb="0">Gallery</h2>
  </div>

  <!-- Category filters -->
  <div flex="~ wrap" gap="1" mb="4">
    {#each categories as cat}
      <button
        border="~ black" rounded="0" p="1" font="mono"
        bg={activeCategory === cat ? "black" : "transparent"}
        text={activeCategory === cat ? "white" : "black"}
        class="text-xs cursor-pointer"
        onclick={() => activeCategory = cat}
      >
        {cat}
      </button>
    {/each}
  </div>

  {#if filtered.length === 0}
    <div p="4" border="~ black" rounded="0" text="center" class="opacity-30">No items found.</div>
  {:else}
    <div flex="~ wrap" gap="2">
      {#each filtered as item (item._id)}
        <button
          border="~ black" rounded="0" p="0"
          bg="transparent" class="cursor-pointer w-full md:w-1/3 lg:w-1/4 overflow-hidden"
          onclick={() => openItem(item)}
        >
          <div class="aspect-ratio aspect-ratio--1x1 bg-gray-100 overflow-hidden">
            {#if item.muxPlaybackId}
              <div bg="black" flex="~" items="center" justify="center" class="h-full">
                  <span text="white" class="text-xl">▶</span>
              </div>
            {:else if item.thumbnailUrl}
              <img src={item.thumbnailUrl} alt={item.title} class="w-full h-full object-cover" loading="lazy" />
            {:else}
              <div bg="gray-200" flex="~" items="center" justify="center" class="h-full">
                <span text="3xl" class="opacity-20">{item.title[0]}</span>
              </div>
            {/if}
          </div>
          <div p="2" text="left">
            <span text="sm" font="bold" block>{item.title}</span>
            {#if item.year}
              <span text="xs" class="opacity-50">{item.year}</span>
            {/if}
          </div>
        </button>
      {/each}
    </div>
  {/if}
</div>

<!-- Lightbox (manual — no Bits UI dependency) -->
{#if selectedItem}
  <!-- svelte-ignore a11y_click_events_have_key_events -->
  <!-- svelte-ignore a11y_no_static_element_interactions -->
  <div
    class="fixed inset-0 z-50 flex items-center justify-center"
    role="dialog"
    aria-modal="true"
    aria-label={selectedItem.title}
  >
    <!-- Backdrop -->
    <!-- svelte-ignore a11y_click_events_have_key_events -->
    <!-- svelte-ignore a11y_no_static_element_interactions -->
    <div
      bg="black opacity-80"
      class="absolute inset-0"
      onclick={closeItem}
    ></div>

    <!-- Content -->
    <div
      bg="white"
      class="relative z-10 max-w-4xl w-full m-4 max-h-90vh overflow-y-auto border border-black"
    >
      <button
        bg="white" border="b black" p="1" text="sm" font="mono"
        class="cursor-pointer absolute top-0 right-0"
        onclick={closeItem}
        aria-label="Close dialog"
      >
        ✕ CLOSE
      </button>

      <div flex="~ col lg:row" gap="4" p="4" mt="8">
        <div class="w-full lg:w-3/5">
          {#if selectedItem.fullUrl}
            <img src={selectedItem.fullUrl} alt={selectedItem.title} class="w-full border border-black" />
          {:else}
            <div bg="gray-100" flex="~" items="center" justify="center" class="aspect-ratio--16x9 border border-black">
              <span text="6xl" class="opacity-10">{selectedItem.title[0]}</span>
            </div>
          {/if}
        </div>

        <div class="w-full lg:w-2/5" flex="~ col" gap="3">
          <span text="xs" font="mono" class="opacity-50 tracking-wide uppercase">Gallery Item</span>
          <h2 text="xl" font="bold" m="0">{selectedItem.title}</h2>
          {#if selectedItem.year}
            <span text="sm" font="mono" class="opacity-50">{selectedItem.year}</span>
          {/if}
          {#if selectedItem.description}
            <p text="body" mt="2">{selectedItem.description}</p>
          {/if}
          {#if selectedItem.category}
            <div flex="~ wrap" gap="1" mt="2">
              {#each selectedItem.category as cat}
                <span border="~ black" p="1" text="xs" font="mono">{cat}</span>
              {/each}
            </div>
          {/if}
        </div>
      </div>
    </div>
  </div>
{/if}
