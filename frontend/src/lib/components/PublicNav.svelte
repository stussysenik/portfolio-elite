<script lang="ts">
  import { visibleNavItems, navigationState, navigateTo } from "$lib/stores"

  let nav = $derived($visibleNavItems)
  let state = $derived($navigationState)

  const primaryLinks = [
    { label: "Work", route: "/works" },
    { label: "About", route: "/cv" },
    { label: "Journal", route: "/blog" },
  ]

  const secondaryLinks = [
    { label: "Gallery", route: "/gallery" },
    { label: "Labs", route: "/labs" },
    { label: "Process", route: "/process" },
    { label: "Terminal", route: "/terminal" },
    { label: "Contact", route: "/gifts" },
  ]
</script>

<nav class="flex flex-col flex-shrink-0 w-56 h-screen border-r border-border no-print sticky top-0">
  <div class="flex flex-col h-full px-6 py-8">
    <!-- Wordmark -->
    <div class="mb-10">
      <a
        href="/"
        class="no-underline block"
        onclick={(e) => { e.preventDefault(); navigateTo("/") }}
      >
        <span class="font-display text-xl font-700 tracking-tight leading-none block">
          Stüssy
        </span>
        <span class="font-display text-xl font-700 tracking-tight leading-none text-accent block">
          Senik
        </span>
      </a>
      <p class="font-body text-xs text-muted mt-2 leading-relaxed">
        Brands & Design<br/>Communication
      </p>
      <p class="font-body text-xs text-muted-light mt-1">
        NYC
      </p>
    </div>

    <!-- Primary nav -->
    <div class="mb-8">
      <span class="font-mono text-2xs tracking-widest uppercase text-muted-light mb-3 block">Navigation</span>
      <div class="flex flex-col gap-px">
        <a href="/" class="block px-0 py-1.5 text-sm font-body text-ink no-underline border-l-2"
           class:border-accent={state.currentPage === "/"}
           class:border-transparent={state.currentPage !== "/"}
           class:font-500={state.currentPage === "/"}
           class:text-muted={state.currentPage !== "/"}
           onclick={(e) => { e.preventDefault(); navigateTo("/") }}>Home</a>
        {#each primaryLinks as link}
          <a href={link.route} class="block px-0 py-1.5 text-sm font-body text-ink no-underline border-l-2"
             class:border-accent={state.currentPage === link.route}
             class:border-transparent={state.currentPage !== link.route}
            class:font-500={state.currentPage === link.route}
            class:text-muted={state.currentPage !== link.route}
             onclick={(e) => { e.preventDefault(); navigateTo(link.route) }}>{link.label}</a>
        {/each}
      </div>
    </div>

    <!-- Secondary nav -->
    <div class="mb-8">
      <span class="font-mono text-2xs tracking-widest uppercase text-muted-light mb-3 block">Explore</span>
      <div class="flex flex-col gap-px">
        {#each secondaryLinks as link}
          <a href={link.route} class="block px-0 py-1 text-xs font-body no-underline"
             class:text-accent={state.currentPage === link.route}
             class:text-muted={state.currentPage !== link.route}
             onclick={(e) => { e.preventDefault(); navigateTo(link.route) }}>{link.label}</a>
        {/each}
      </div>
    </div>

    <!-- Status & footer -->
    <div class="mt-auto">
      <div class="flex items-center gap-2 mb-4">
        <span class="w-1.5 h-1.5 rounded-full bg-accent"></span>
        <span class="font-mono text-2xs text-muted">Available for projects</span>
      </div>
      <div class="font-mono text-2xs text-muted-light">
        <p>Stüssy Senik LLC</p>
        <p>© 2026</p>
      </div>
    </div>
  </div>
</nav>
