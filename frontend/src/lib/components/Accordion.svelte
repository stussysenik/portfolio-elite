<script lang="ts">
  import { Accordion } from "bits-ui"

  interface AccordionItem {
    value: string
    title: string
    content: string
  }

  let {
    items,
    type = "single",
  }: {
    items: AccordionItem[]
    type?: "single" | "multiple"
  } = $props()
</script>

<Accordion.Root {type}>
  {#each items as item}
    <Accordion.Item {item.value} border="b black">
      <Accordion.Header>
        <Accordion.Trigger
          flex="~" items="center" justify="between"
          w="full" p="3" border="none" bg="white"
          class="cursor-pointer"
          font="mono" text="body"
          aria-label="Toggle {item.title}"
        >
          <span text="sm" font="bold" tracking="wide" uppercase>{item.title}</span>
          <span text="xs" class="opacity-40 transition-transform duration-200" aria-hidden="true">▼</span>
        </Accordion.Trigger>
      </Accordion.Header>
      <Accordion.Content p="x-3 y-2" class="overflow-hidden">
        <p text="sm" class="opacity-60" m="0">{item.content}</p>
      </Accordion.Content>
    </Accordion.Item>
  {/each}
</Accordion.Root>
