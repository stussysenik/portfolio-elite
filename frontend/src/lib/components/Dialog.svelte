<script lang="ts">
  import { Dialog } from "bits-ui"

  let {
    open = $bindable(false),
    title = "",
    description = "",
    onOpenChange,
    children,
  }: {
    open: boolean
    title?: string
    description?: string
    onOpenChange?: (open: boolean) => void
    children?: import("svelte").Snippet
  } = $props()

  const handleOpenChange = (o: boolean) => {
    open = o
    onOpenChange?.(o)
  }
</script>

<Dialog.Root bind:open onOpenChange={handleOpenChange}>
  <Dialog.Portal>
    <Dialog.Overlay fixed inset="0" bg="black" class="opacity-50 z-40" />
    <Dialog.Content
      fixed top="1/2" left="1/2"
      class="transform -translate-x-1/2 -translate-y-1/2 z-50"
      bg="white" border="~ black"
      p="6"
      style="max-width: 90vw; width: 32rem"
    >
      {#if title}
        <Dialog.Title text="xl" font="bold" mt="0" mb="2">
          {title}
        </Dialog.Title>
      {/if}
      {#if description}
        <Dialog.Description text="body" class="opacity-60" mb="4">
          {description}
        </Dialog.Description>
      {/if}

      {#if children}
        {@render children()}
      {/if}

      <Dialog.Close
        absolute top="3" right="3"
        border="~ black" bg="white"
        p="1" w="8" h="8"
        flex="~" items="center" justify="center"
        font="mono" text="sm"
        aria-label="Close dialog"
        class="cursor-pointer rounded-0"
      >
        ×
      </Dialog.Close>
    </Dialog.Content>
  </Dialog.Portal>
</Dialog.Root>
