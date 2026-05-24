<script lang="ts">
  import { navigationState } from "$lib/stores"
  import BaseLayout from "$lib/layouts/BaseLayout.svelte"
  import PublicNav from "$lib/components/PublicNav.svelte"

  import HeroSection from "$lib/sections/HeroSection.svelte"
  import WorksSection from "$lib/sections/WorksSection.svelte"
  import BlogSection from "$lib/sections/BlogSection.svelte"
  import CvSection from "$lib/sections/CvSection.svelte"
  import TerminalSection from "$lib/sections/TerminalSection.svelte"
  import OsSection from "$lib/sections/OsSection.svelte"
  import ProcessSection from "$lib/sections/ProcessSection.svelte"
  import GallerySection from "$lib/sections/GallerySection.svelte"
  import LabsSection from "$lib/sections/LabsSection.svelte"
  import LikesSection from "$lib/sections/LikesSection.svelte"
  import TalksSection from "$lib/sections/TalksSection.svelte"
  import MinorSection from "$lib/sections/MinorSection.svelte"
  import GiftsSection from "$lib/sections/GiftsSection.svelte"
  import HireSection from "$lib/sections/HireSection.svelte"
  import AcademiaSection from "$lib/sections/AcademiaSection.svelte"
  import ScratchpadSection from "$lib/sections/ScratchpadSection.svelte"

  import {
    heroStore,
    worksStore,
    featuredWorksStore,
    cvStore,
    blogStore,
    galleryStore,
    labsStore,
    likesStore,
    talksStore,
    minorStore,
    academiaStore,
    giftsStore,
  } from "$lib/stores/data"

  import { navigateTo } from "$lib/stores"

  // Subscribe to data stores
  const heroData = $heroStore
  const worksData = $worksStore
  const featuredWorksData = $featuredWorksStore
  const cvData = $cvStore
  const blogData = $blogStore
  const galleryData = $galleryStore
  const labsData = $labsStore
  const likesData = $likesStore
  const talksData = $talksStore
  const minorData = $minorStore
  const academiaData = $academiaStore
  const giftsData = $giftsStore

  // Simple page router
  let currentRoute = $derived($navigationState.currentPage)

  let path = $state("/")
  let page = $derived(path.split("?")[0])
  let blogSlug = $derived(page.startsWith("/blog/") ? page.replace("/blog/", "") : null)

  // Listen for popstate
  if (typeof window !== "undefined") {
    path = window.location.pathname
    window.addEventListener("popstate", () => {
      path = window.location.pathname
    })
  }

  const handleNav = (route: string) => {
    history.pushState({}, "", route)
    path = route
    navigateTo(route)
  }
</script>

<BaseLayout>
  {#snippet nav()}
    <PublicNav />
  {/snippet}

  <div>
    {#if page === "/"}
      <HeroSection
        data={heroData.data}
        featuredWorks={featuredWorksData.data}
        recentWorks={worksData.data.slice(0, 4)}
      />

    {:else if page === "/works"}
      <WorksSection works={worksData.data} />

    {:else if page === "/cv"}
      <CvSection profile={cvData.data.profile} entries={cvData.data.entries} sections={cvData.data.sections} />

    {:else if page === "/blog" || blogSlug}
      <BlogSection posts={blogData.data} path={path} />

    {:else if page === "/terminal"}
      <TerminalSection />

    {:else if page === "/os"}
      <OsSection />

    {:else if page === "/process"}
      <ProcessSection />

    {:else if page === "/gallery"}
      <GallerySection items={galleryData.data} />

    {:else if page === "/labs"}
      <LabsSection labs={labsData.data} />

    {:else if page === "/likes"}
      <LikesSection categories={likesData.data} />

    {:else if page === "/talks"}
      <TalksSection talks={talksData.data} />

    {:else if page === "/minor"}
      <MinorSection items={minorData.data} />

    {:else if page === "/gifts"}
      <GiftsSection title={giftsData.data.title} manifesto={giftsData.data.manifesto} callToAction={giftsData.data.callToAction} email={giftsData.data.email} />

    {:else if page === "/hire"}
      <HireSection />

    {:else if page === "/academia"}
      <AcademiaSection entries={academiaData.data} />

    {:else if page === "/scratchpad"}
      <ScratchpadSection />

    {:else}
      <div class="section-hero" flex="~ col" items="center" justify="center" style="min-height: 60vh">
        <h1 text="4xl" font="bold" mb="2">404</h1>
        <p text="body" class="opacity-50" mb="4">Page not found: {page}</p>
        <a href="/" border="~ black" p="2" class="no-underline" onclick={(e) => { e.preventDefault(); handleNav("/") }}>Return Home →</a>
      </div>
    {/if}
  </div>
</BaseLayout>
