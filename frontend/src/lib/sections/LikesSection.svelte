<script lang="ts">
  // Record<string, string[]> where each key is a category name and value is items
  interface Props {
    categories: { title: string; items: string[] }[]
  }

  let { categories = [] }: Props = $props()
</script>

<div section-likes>
  <div mb="4">
    <span text="xs" font="mono" tracking="wide" uppercase class="opacity-50">Curated Lists</span>
    <h2 text="2xl" font="bold" mt="1" mb="0">Likes</h2>
  </div>

  <div flex="~ wrap" gap="2">
    {#each categories as cat}
      <div class="w-full md:w-1/2 lg:w-1/3">
        <div border="~ black" rounded="0" p="3" class="h-full">
          <h3 text="lg" font="bold" mt="0" mb="2">{cat.title}</h3>
          <ul class="list-disc pl-4" m="0">
            {#each cat.items as item}
              <li text="sm" p="y-1">{item}</li>
            {/each}
          </ul>
        </div>
      </div>
    {/each}
  </div>

  <div mt="6" p="4" border="~ black dashed" text="center">
    <p text="sm" font="mono" class="opacity-60">
      Want to send something? <a href="/gifts" border="b black" class="no-underline hover:bg-black hover:text-white">Gifts →</a>
    </p>
  </div>
</div>
