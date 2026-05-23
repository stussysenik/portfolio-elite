# Portfolio Elite — Seed Data
# Populates the database with real content for Mengxuan "Stüssy Senik" Zou

alias Portfolio.{Repo, Content, Config, Meta}

Repo.delete_all(Content.LikesCategory)
Repo.delete_all(Content.HeroCaseStudy)
Repo.delete_all(Content.LabEntry)
Repo.delete_all(Content.MinorEntry)
Repo.delete_all(Content.GalleryItem)
Repo.delete_all(Content.BlogPost)
Repo.delete_all(Content.TalksEntry)
Repo.delete_all(Content.AcademicEntry)
Repo.delete_all(Content.WorksEntry)
Repo.delete_all(Content.CvLanguage)
Repo.delete_all(Content.CvEntry)
Repo.delete_all(Content.CvProfile)
Repo.delete_all(Meta.CvSection)
Repo.delete_all(Config.GiftsConfig)
Repo.delete_all(Config.ProcessConfig)
Repo.delete_all(Config.OsConfig)
Repo.delete_all(Config.TerminalConfig)
Repo.delete_all(Config.HeroConfig)
Repo.delete_all(Config.SiteConfig)
Repo.delete_all(Meta.SectionRegistry)
Repo.delete_all(Meta.Page)

# ── CV Profile ──
profile = %Content.CvProfile{
  name: "MENGXUAN \"SENIK\" ZOU",
  job_title: "Design Engineer",
  url: "https://stussysenik.com",
  summary: "I build design engineering systems that bridge the gap between design tools and production code. Full-stack systems thinker working at the compiler level.",
  short_bio: "Design Engineer based in NYC and Prague. Building compiler-level design systems, real-time creative tools, and developer infrastructure.",
  location: "NYC / PRAGUE",
  available: true,
  email: "hello@stussysenik.com",
  edition: "2026",
  created_date: "2024",
  same_as: [
    %{label: "GitHub", url: "https://github.com/stussysenik"},
    %{label: "LinkedIn", url: "https://linkedin.com/in/stussysenik"}
  ],
  knows_about: [
    %{label: "Design Engineering", level: 100},
    %{label: "Compiler Design", level: 85},
    %{label: "Creative Coding", level: 90},
    %{label: "Systems Architecture", level: 88}
  ],
  taglines: [
    %{text: "Design is a compiler target."},
    %{text: "Layout is computable data."},
    %{text: "State is a DAG, not a tree."}
  ]
}
Repo.insert!(profile)

# ── CV Entries ──
[
  %{type: "work", title: "Design Engineer", organization: "Independent", location: "NYC / PRAGUE", start_date: "2024", end_date: "Present", description: "Full-stack design engineering. Building compiler-level design systems, real-time creative tools, and developer infrastructure. Specializing in the membrane between design tools and production code.", tools: ["Elixir", "TypeScript", "Svelte", "Rust", "Swift"], order: 1},
  %{type: "work", title: "Creative Technologist", organization: "@WAVELENGTH RADIO", location: "NYC", start_date: "2022", end_date: "2024", description: "Built real-time audio visualization systems. Designed and implemented interactive radio experiences with WebAudio and WebGL.", tools: ["TypeScript", "WebGL", "WebAudio", "React"], order: 2},
  %{type: "work", title: "Senior Frontend Engineer", organization: "Various", location: "NYC / Remote", start_date: "2020", end_date: "2022", description: "Led frontend architecture for design-intensive applications. Built component systems bridging Figma design tokens to production code.", tools: ["React", "TypeScript", "Three.js", "Figma API"], order: 3},
  %{type: "education", title: "BFA / BEng", organization: "The Cooper Union", start_date: "2013", end_date: "2017", description: "Dual degree in Fine Arts and Electrical Engineering. Thesis on computational design systems bridging art and engineering.", order: 4},
  %{type: "award", title: "Design Engineering Fellowship", organization: "Independent Research", start_date: "2025", description: "Self-directed research fellowship exploring the intersection of compilers, design tools, and creative coding.", order: 5},
  %{type: "publication", title: "On Design Engineering", organization: "Personal Blog", start_date: "2025", description: "Series of essays on design engineering as a discipline — bridging the gap between design tools and production systems.", url: "https://stussysenik.com/blog", order: 6},
]
|> Enum.each(fn attrs ->
  %Content.CvEntry{} |> Content.CvEntry.changeset(attrs) |> Repo.insert!()
end)

# ── CV Sections ──
[
  %{name: "Experience", type: "work", order: 1},
  %{name: "Education", type: "education", order: 2},
  %{name: "Awards", type: "award", order: 3},
  %{name: "Publications", type: "publication", order: 4},
]
|> Enum.each(fn attrs ->
  %Meta.CvSection{} |> Meta.CvSection.changeset(attrs) |> Repo.insert!()
end)

# ── CV Languages ──
[
  %{name: "English", level: "Native", order: 1},
  %{name: "Mandarin Chinese", level: "Native", order: 2},
  %{name: "TypeScript", level: "Fluent", order: 3},
  %{name: "Elixir", level: "Fluent", order: 4},
  %{name: "Rust", level: "Proficient", order: 5},
]
|> Enum.each(fn attrs ->
  %Content.CvLanguage{} |> Content.CvLanguage.changeset(attrs) |> Repo.insert!()
end)

# ── Works Entries ──
[
  %{title: "mymind.com Clone", url: "https://github.com/stussysenik/mymind-clone", link_label: "GitHub", category: "tool", description: "Feature-complete clone of mymind.com — an AI-powered visual bookmarking tool. Built with modern design engineering practices.", tools: ["React", "TypeScript", "AI/ML", "PostgreSQL"], year: 2025, order: 1, featured: "featured"},
  %{title: "iPod Emulator", url: "https://github.com/stussysenik/ipod-emulator", link_label: "GitHub", category: "experiment", description: "Faithful iPod Classic emulator with click wheel UX, running in the browser with Web Audio API.", tools: ["Svelte", "Web Audio", "CSS", "Canvas"], year: 2024, order: 2},
  %{title: "AR Face Filter Engine", url: "https://github.com/stussysenik/ar-face-filter", link_label: "GitHub", category: "experiment", description: "Real-time AR face filter engine using MediaPipe and WebGL. Edge-computed facial landmark detection with creative shader effects.", tools: ["TypeScript", "WebGL", "MediaPipe", "GLSL"], year: 2024, order: 3},
  %{title: "Typewriter Editor", url: "https://github.com/stussysenik/typewriter", link_label: "GitHub", category: "tool", description: "Distraction-free writing environment with typewriter scrolling and mechanical keyboard sound synthesis.", tools: ["Svelte", "Web Audio", "IndexedDB", "CSS"], year: 2024, order: 4},
  %{title: "Clean Writer", url: "https://github.com/stussysenik/clean-writer", link_label: "GitHub", category: "tool", description: "Minimalist writing app with real-time markdown preview and focus mode. Built as a study in constraint-driven design.", tools: ["TypeScript", "Svelte", "localStorage", "UnoCSS"], year: 2023, order: 5},
  %{title: "PH-213 Quantum Viz", url: "https://github.com/stussysenik/ph213-viz", link_label: "GitHub", category: "experiment", description: "Interactive visualizations for quantum mechanics concepts. Built for physics education with real-time WebGL rendering.", tools: ["Three.js", "TypeScript", "WebGL", "GLSL"], year: 2023, order: 6},
  %{title: "DVD Screensaver Animation", url: "https://github.com/stussysenik/dvd-screensaver", link_label: "GitHub", category: "experiment", description: "Nostalgic DVD logo bounce animation with perfect corner-hit detection and celebration effects.", tools: ["Canvas", "JavaScript", "CSS"], year: 2022, order: 7},
  %{title: "@WAVELENGTH RADIO", url: "https://wavelength.radio", link_label: "Live", category: "project", description: "Interactive internet radio station. Real-time audio visualization, live chat, and community-driven playlists.", tools: ["Elixir", "Phoenix", "WebSocket", "WebGL"], year: 2022, order: 8, featured: "featured"},
]
|> Enum.each(fn attrs ->
  %Content.WorksEntry{} |> Content.WorksEntry.changeset(attrs) |> Repo.insert!()
end)

# ── Blog Posts ──
[
  %{title: "What Is Design Engineering?", slug: "what-is-design-engineering", excerpt: "Design engineering is a discipline that bridges the gap between design tools and production code. It treats design as a compiler target, not a static artifact.", tags: ["design-engineering", "philosophy"], published_at: "2025-06-01", order: 1},
  %{title: "Layout Is Computable Data", slug: "layout-is-computable-data", excerpt: "Why treating layout as a computation rather than a style declaration changes everything about how we build interfaces.", tags: ["layout", "design-systems", "compilers"], published_at: "2025-05-15", order: 2},
  %{title: "State as a Directed Acyclic Graph", slug: "state-as-dag", excerpt: "Most UI state is modeled as a tree. But the most elegant state machines form DAGs — and the difference is profound.", tags: ["state-management", "xstate", "architecture"], published_at: "2025-04-20", order: 3},
  %{title: "The Route Should Explain the System", slug: "route-explains-system", excerpt: "On URL design as information architecture. A well-designed route structure is self-documenting — it tells you what the system does before you read any code.", tags: ["architecture", "routing", "design"], published_at: "2025-03-10", order: 4},
]
|> Enum.each(fn attrs ->
  %Content.BlogPost{} |> Content.BlogPost.changeset(attrs) |> Repo.insert!()
end)

# ── Gallery Items (placeholder — replace with real images) ──
[
  %{title: "Compiler Explorer Screenshot", category: ["tools", "ui"], year: 2025, description: "A compiler explorer interface for design systems — translating design tokens to production code in real time.", order: 1},
  %{title: "AR Face Filter Demo", category: ["experiments", "ar"], year: 2024, description: "Real-time augmented reality face filter running in the browser with MediaPipe and WebGL shaders.", order: 2},
  %{title: "iPod Emulator Interface", category: ["experiments", "ui"], year: 2024, description: "Faithful recreation of the iPod Classic interface, pixel-perfect with click wheel interaction.", order: 3},
  %{title: "Typewriter Screenshot", category: ["tools", "ui"], year: 2024, description: "Distraction-free writing environment with mechanical keyboard sounds and typewriter scrolling.", order: 4},
]
|> Enum.each(fn attrs ->
  %Content.GalleryItem{} |> Content.GalleryItem.changeset(attrs) |> Repo.insert!()
end)

# ── Labs ──
[
  %{title: "Design Token Compiler", slug: "design-token-compiler", description: "Compiles Figma design tokens to production-ready TypeScript, CSS, and SwiftUI code. AST-based transformation pipeline.", status: :experimental, date: "2025", tags: ["compiler", "design-systems", "typescript", "swift"], order: 1},
  %{title: "WebGPU Shader Playground", slug: "webgpu-shader-playground", description: "Interactive WebGPU compute shader environment. Write, compile, and visualize GPU shaders in real time.", status: :experimental, date: "2025", tags: ["webgpu", "wgsl", "graphics", "compute"], order: 2},
  %{title: "Rust WASM Creative Coding", slug: "rust-wasm-cc", description: "Creative coding toolkit compiled from Rust to WASM. SIMD-accelerated particle systems and physics simulations.", status: :beta, date: "2024", tags: ["rust", "wasm", "creative-coding", "simd"], memory_budget: 64, order: 3},
  %{title: "ReScript Layout Engine", slug: "rescript-layout-engine", description: "Layout computation engine written in ReScript. Compiles to pure functions — no runtime framework needed.", status: :stable, date: "2025", tags: ["rescript", "layout", "functional", "compiler"], order: 4},
]
|> Enum.each(fn attrs ->
  %Content.LabEntry{} |> Content.LabEntry.changeset(attrs) |> Repo.insert!()
end)

# ── Likes Categories ──
[
  %{title: "Software I Use Daily", items: ["Elixir / Phoenix", "TypeScript", "Svelte", "Neovim", "Ghostty", "Zellij", "Obsidian"], order: 1},
  %{title: "Design Tools", items: ["Figma", "Linear", "Arc Browser", "Raycast", "CleanShot X", "Screen Studio"], order: 2},
  %{title: "Books That Shaped Me", items: ["A Philosophy of Software Design — Ousterhout", "The Design of Everyday Things — Norman", "Structure and Interpretation of Computer Programs", "Thinking with Types — Sandy Maguire", "Category Theory for Programmers — Milewski"], order: 3},
  %{title: "Music for Deep Work", items: ["Jon Hopkins", "Nils Frahm", "Floating Points", "Kiasmos", "Rival Consoles", "Boards of Canada"], order: 4},
  %{title: "Hardware & Tools", items: ["MacBook Pro", "Mechanical Keyboard (Topre)", "Ultrawide Monitor", "Sony A7C", "Raspberry Pi Cluster"], order: 5},
  %{title: "Podcasts & Essays", items: ["Future of Coding", "Stratechery", "Works in Progress", "The Gradient", "Metamuse"], order: 6},
]
|> Enum.each(fn attrs ->
  %Content.LikesCategory{} |> Content.LikesCategory.changeset(attrs) |> Repo.insert!()
end)

# ── Talks ──
[
  %{entry_type: "talk", title: "Design Engineering: Closing the Design-Production Gap", year: 2025, month: 4, description: "Keynote on treating design as a compiler target — building the pipeline from Figma to production.", links: [%{label: "Slides", url: "#"}], order: 1},
  %{entry_type: "talk", title: "Layout Is Computable Data", year: 2024, month: 10, description: "Talk on why layout algorithms should be pure functions of data, not mutable CSS declarations.", links: [%{label: "Video", url: "#"}, %{label: "Slides", url: "#"}], order: 2},
  %{entry_type: "talk", title: "State Machines for Creative Interfaces", year: 2024, month: 6, description: "Using XState and finite state machines to model complex creative UI flows.", links: [%{label: "Video", url: "#"}], order: 3},
  %{entry_type: "interview", title: "The State of Design Engineering", year: 2025, month: 3, description: "Interview on the emerging role of design engineers and the tools they need.", links: [%{label: "Podcast", url: "#"}], order: 4},
  %{entry_type: "interview", title: "Building Tools at the Compiler Level", year: 2024, month: 11, description: "Discussion on why the most impactful design tools operate at the compiler/transpiler level.", links: [%{label: "Article", url: "#"}], order: 5},
]
|> Enum.each(fn attrs ->
  %Content.TalksEntry{} |> Content.TalksEntry.changeset(attrs) |> Repo.insert!()
end)

# ── Minor Entries ──
[
  %{category: "learned", text: "ReScript's type system is excellent for layout computation — variants map naturally to design decisions.", year: 2025, order: 1},
  %{category: "learned", text: "UnoCSS attributify mode removes the cognitive gap between markup and styles.", year: 2025, order: 2},
  %{category: "learned", text: "Svelte 5 runes ($state, $derived, $effect) are a simpler mental model than React hooks.", year: 2025, order: 3},
  %{category: "underrated", text: "Elixir/Phoenix for serving design system data — LiveView is overkill, REST+JSON works fine.", year: 2025, order: 4},
  %{category: "underrated", text: "Effect/Schema for runtime validation of design token pipelines.", year: 2025, order: 5},
  %{category: "overrated", text: "Design tools that don't export structured, machine-readable data.", year: 2025, order: 6},
  %{category: "lost", text: "Hours debugging WebGL shader precision issues across GPU vendors.", year: 2024, order: 7},
  %{category: "broken", text: "npm dependency trees. They keep growing. The tree is now self-aware.", year: 2025, order: 8},
  %{category: "confused", text: "Why Vercel's AI SDK has more stars than some compilers.", year: 2025, order: 9},
]
|> Enum.each(fn attrs ->
  %Content.MinorEntry{} |> Content.MinorEntry.changeset(attrs) |> Repo.insert!()
end)

# ── Academia ──
[
  %{title: "Neural Radiance Fields (NeRF) Reimplementation", authors: "Stussy Senik (re-implementation)", venue: "UC Berkeley / Google Research", year: 2020, description: "Reimplementation of the original NeRF paper with interactive visualizations and explainer diagrams.", order: 1},
  %{title: "Stable Diffusion from Scratch", authors: "Stussy Senik (educational re-implementation)", venue: "Stability AI / LMU Munich", year: 2022, description: "Step-by-step reimplementation of latent diffusion models for educational purposes with visual walkthrough.", order: 2},
  %{title: "Conway's Game of Life GPU Simulation", authors: "Stussy Senik", venue: "Independent", year: 2023, description: "WebGPU-accelerated Conway's Game of Life with interactive controls, color mapping, and pattern library.", order: 3},
]
|> Enum.each(fn attrs ->
  %Content.AcademicEntry{} |> Content.AcademicEntry.changeset(attrs) |> Repo.insert!()
end)

# ── Config: Site Config ──
%Config.SiteConfig{
  mode: :"multi-page",
  section_order: ["hero", "works", "cv", "process", "blog", "gallery", "labs", "talks", "likes", "minor", "academia", "terminal", "os", "gifts", "hire", "scratchpad"],
  nav_mode: :sidebar,
  footer_edition: "Edition 1",
  footer_year: "2026"
}
|> Repo.insert!()

# ── Config: Hero ──
%Config.HeroConfig{
  show_ascii_donut: true,
  show_ascii_wave: false,
  show_velocity: false,
  hero_name_size: 4.5,
  hero_name_weight: 900
}
|> Repo.insert!()

# ── Config: Terminal ──
%Config.TerminalConfig{
  fortunes: [
    "The best code is no code at all.",
    "Layout is computable data, not mutable style.",
    "State is a directed acyclic graph — not a tree.",
    "Design is a compiler target.",
    "The route should explain the system, not only describe taste."
  ],
  whoami_output: "MENGXUAN \"SENIK\" ZOU — Design Engineer",
  packages: [
    %{name: "svelte", version: "5.0"},
    %{name: "xstate", version: "5.14"},
    %{name: "effect", version: "3.8"},
    %{name: "rescript", version: "12.0"},
    %{name: "unocss", version: "0.65"},
    %{name: "elixir", version: "1.17"}
  ],
  skills: [
    %{name: "TypeScript", level: 90},
    %{name: "Elixir", level: 80},
    %{name: "Svelte", level: 90},
    %{name: "Rust", level: 60},
    %{name: "Design Systems", level: 100}
  ]
}
|> Repo.insert!()

# ── Config: OS Desktop ──
%Config.OsConfig{
  icons: [
    %{label: "README.txt", icon: "📄"},
    %{label: "My Computer", icon: "💻"},
    %{label: "Works", icon: "📁"},
    %{label: "Recycle Bin", icon: "🗑️"}
  ],
  desktop_color: "#008080"
}
|> Repo.insert!()

# ── Config: Gifts ──
%Config.GiftsConfig{
  title: "Gifts & Contact",
  manifesto: "I believe in design engineering as a craft. The tools we use shape the things we build. If you'd like to collaborate, commission work, or just say hello — reach out.",
  call_to_action: "Get in touch",
  contact_email: "hello@stussysenik.com"
}
|> Repo.insert!()

# ── Config: Process ──
%Config.ProcessConfig{
  phases: [
    %{number: 1, title: "Imagine", description: "Start with the system, not the artifact. Design the pipeline before the output."},
    %{number: 2, title: "Re-think", description: "Challenge every assumption. The right abstraction emerges from questioning the wrong one."},
    %{number: 3, title: "Ship", description: "Code is a liability. Ship the minimum viable system, then iterate based on real usage."}
  ]
}
|> Repo.insert!()

# ── Section Registry (Navigation) ──
[
  %{section_id: "hero", label: "Home", route: "/", order: 1, visible: true},
  %{section_id: "works", label: "Works", route: "/works", order: 2, visible: true},
  %{section_id: "cv", label: "CV", route: "/cv", order: 3, visible: true},
  %{section_id: "process", label: "Process", route: "/process", order: 4, visible: true},
  %{section_id: "blog", label: "Blog", route: "/blog", order: 5, visible: true},
  %{section_id: "gallery", label: "Gallery", route: "/gallery", order: 6, visible: true},
  %{section_id: "labs", label: "Labs", route: "/labs", order: 7, visible: true},
  %{section_id: "talks", label: "Talks", route: "/talks", order: 8, visible: true},
  %{section_id: "likes", label: "Likes", route: "/likes", order: 9, visible: true},
  %{section_id: "minor", label: "Minor", route: "/minor", order: 10, visible: true},
  %{section_id: "academia", label: "Academia", route: "/academia", order: 11, visible: true},
  %{section_id: "terminal", label: "Terminal", route: "/terminal", order: 12, visible: true},
  %{section_id: "os", label: "OS", route: "/os", order: 13, visible: true},
  %{section_id: "gifts", label: "Gifts", route: "/gifts", order: 14, visible: true},
  %{section_id: "hire", label: "Hire", route: "/hire", order: 15, visible: true},
  %{section_id: "scratchpad", label: "Scratchpad", route: "/scratchpad", order: 16, visible: true},
]
|> Enum.each(fn attrs ->
  %Meta.SectionRegistry{} |> Meta.SectionRegistry.changeset(attrs) |> Repo.insert!()
end)

IO.puts("✅ Seeds planted! Portfolio data populated.")
