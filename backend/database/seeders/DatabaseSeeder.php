<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class DatabaseSeeder extends Seeder
{
  public function run(): void
  {
    // ── Clear existing data ──
    DB::statement('SET session_replication_role = replica;');
    $tables = [
      'likes_categories', 'hero_case_studies', 'lab_entries', 'minor_entries',
      'gallery_items', 'blog_posts', 'talks_entries', 'academic_entries',
      'works_entries', 'cv_languages', 'cv_entries', 'cv_profile',
      'cv_sections', 'gifts_config', 'process_config', 'os_config',
      'terminal_config', 'hero_config', 'site_config', 'section_registry',
      'pages', 'display_config', 'thumbnail_config', 'admin_history',
      'media_assets', 'photo_collections', 'github_projects', 'project_showcases',
      'themes', 'feature_flags',
    ];
    foreach ($tables as $table) {
      DB::table($table)->truncate();
    }
    DB::statement('SET session_replication_role = origin;');

    // ── CV Profile ──
    DB::table('cv_profile')->insert([
      'name' => 'MENGXUAN "SENIK" ZOU',
      'job_title' => 'Design Engineer',
      'url' => 'https://stussysenik.com',
      'summary' => 'I build design engineering systems that bridge the gap between design tools and production code. Full-stack systems thinker working at the compiler level.',
      'short_bio' => 'Design Engineer based in NYC and Prague. Building compiler-level design systems, real-time creative tools, and developer infrastructure.',
      'location' => 'NYC / PRAGUE',
      'available' => true,
      'email' => 'hello@stussysenik.com',
      'edition' => '2026',
      'created_date' => '2024',
      'same_as' => json_encode([
        ['label' => 'GitHub', 'url' => 'https://github.com/stussysenik'],
        ['label' => 'LinkedIn', 'url' => 'https://linkedin.com/in/stussysenik'],
      ]),
      'knows_about' => json_encode([
        ['label' => 'Design Engineering', 'level' => 100],
        ['label' => 'Compiler Design', 'level' => 85],
        ['label' => 'Creative Coding', 'level' => 90],
        ['label' => 'Systems Architecture', 'level' => 88],
      ]),
      'taglines' => json_encode([
        ['text' => 'Design is a compiler target.'],
        ['text' => 'Layout is computable data.'],
        ['text' => 'State is a DAG, not a tree.'],
      ]),
      'created_at' => now(),
      'updated_at' => now(),
    ]);

    // ── CV Entries ──
    $cvEntries = [
      ['type' => 'work', 'title' => 'Design Engineer', 'organization' => 'Independent', 'location' => 'NYC / PRAGUE', 'start_date' => '2024', 'end_date' => 'Present', 'description' => 'Full-stack design engineering. Building compiler-level design systems, real-time creative tools, and developer infrastructure.', 'tools' => json_encode(['Elixir', 'TypeScript', 'Svelte', 'Rust', 'Swift']), 'order' => 1],
      ['type' => 'work', 'title' => 'Creative Technologist', 'organization' => '@WAVELENGTH RADIO', 'location' => 'NYC', 'start_date' => '2022', 'end_date' => '2024', 'description' => 'Built real-time audio visualization systems. Designed and implemented interactive radio experiences with WebAudio and WebGL.', 'tools' => json_encode(['TypeScript', 'WebGL', 'WebAudio', 'React']), 'order' => 2],
      ['type' => 'work', 'title' => 'Senior Frontend Engineer', 'organization' => 'Various', 'location' => 'NYC / Remote', 'start_date' => '2020', 'end_date' => '2022', 'description' => 'Led frontend architecture for design-intensive applications. Built component systems bridging Figma design tokens to production code.', 'tools' => json_encode(['React', 'TypeScript', 'Three.js', 'Figma API']), 'order' => 3],
      ['type' => 'education', 'title' => 'BFA / BEng', 'organization' => 'The Cooper Union', 'start_date' => '2013', 'end_date' => '2017', 'description' => 'Dual degree in Fine Arts and Electrical Engineering. Thesis on computational design systems bridging art and engineering.', 'order' => 4],
      ['type' => 'award', 'title' => 'Design Engineering Fellowship', 'organization' => 'Independent Research', 'start_date' => '2025', 'description' => 'Self-directed research fellowship exploring the intersection of compilers, design tools, and creative coding.', 'order' => 5],
      ['type' => 'publication', 'title' => 'On Design Engineering', 'organization' => 'Personal Blog', 'start_date' => '2025', 'description' => 'Series of essays on design engineering as a discipline.', 'url' => 'https://stussysenik.com/blog', 'order' => 6],
    ];
    foreach ($cvEntries as $entry) {
      DB::table('cv_entries')->insert(array_merge($entry, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── CV Sections ──
    foreach ([
      ['name' => 'Experience', 'type' => 'work', 'order' => 1],
      ['name' => 'Education', 'type' => 'education', 'order' => 2],
      ['name' => 'Awards', 'type' => 'award', 'order' => 3],
      ['name' => 'Publications', 'type' => 'publication', 'order' => 4],
    ] as $section) {
      DB::table('cv_sections')->insert(array_merge($section, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── CV Languages ──
    foreach ([
      ['name' => 'English', 'level' => 'Native', 'order' => 1],
      ['name' => 'Mandarin Chinese', 'level' => 'Native', 'order' => 2],
      ['name' => 'TypeScript', 'level' => 'Fluent', 'order' => 3],
      ['name' => 'Elixir', 'level' => 'Fluent', 'order' => 4],
      ['name' => 'Rust', 'level' => 'Proficient', 'order' => 5],
    ] as $lang) {
      DB::table('cv_languages')->insert(array_merge($lang, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Works Entries ──
    $works = [
      ['title' => 'mymind.com Clone', 'url' => 'https://github.com/stussysenik/mymind-clone', 'link_label' => 'GitHub', 'category' => 'tool', 'description' => 'Feature-complete clone of mymind.com — an AI-powered visual bookmarking tool.', 'tools' => json_encode(['React', 'TypeScript', 'AI/ML', 'PostgreSQL']), 'year' => 2025, 'featured' => 'featured', 'order' => 1],
      ['title' => 'iPod Emulator', 'url' => 'https://github.com/stussysenik/ipod-emulator', 'link_label' => 'GitHub', 'category' => 'experiment', 'description' => 'Faithful iPod Classic emulator with click wheel UX, running in the browser with Web Audio API.', 'tools' => json_encode(['Svelte', 'Web Audio', 'CSS', 'Canvas']), 'year' => 2024, 'order' => 2],
      ['title' => 'AR Face Filter Engine', 'url' => 'https://github.com/stussysenik/ar-face-filter', 'link_label' => 'GitHub', 'category' => 'experiment', 'description' => 'Real-time AR face filter engine using MediaPipe and WebGL.', 'tools' => json_encode(['TypeScript', 'WebGL', 'MediaPipe', 'GLSL']), 'year' => 2024, 'order' => 3],
      ['title' => 'Typewriter Editor', 'url' => 'https://github.com/stussysenik/typewriter', 'link_label' => 'GitHub', 'category' => 'tool', 'description' => 'Distraction-free writing environment with typewriter scrolling and mechanical keyboard sound synthesis.', 'tools' => json_encode(['Svelte', 'Web Audio', 'IndexedDB', 'CSS']), 'year' => 2024, 'order' => 4],
      ['title' => 'Clean Writer', 'url' => 'https://github.com/stussysenik/clean-writer', 'link_label' => 'GitHub', 'category' => 'tool', 'description' => 'Minimalist writing app with real-time markdown preview and focus mode.', 'tools' => json_encode(['TypeScript', 'Svelte', 'localStorage', 'UnoCSS']), 'year' => 2023, 'order' => 5],
      ['title' => 'PH-213 Quantum Viz', 'url' => 'https://github.com/stussysenik/ph213-viz', 'link_label' => 'GitHub', 'category' => 'experiment', 'description' => 'Interactive visualizations for quantum mechanics concepts.', 'tools' => json_encode(['Three.js', 'TypeScript', 'WebGL', 'GLSL']), 'year' => 2023, 'order' => 6],
      ['title' => 'DVD Screensaver Animation', 'url' => 'https://github.com/stussysenik/dvd-screensaver', 'link_label' => 'GitHub', 'category' => 'experiment', 'description' => 'Nostalgic DVD logo bounce animation with perfect corner-hit detection.', 'tools' => json_encode(['Canvas', 'JavaScript', 'CSS']), 'year' => 2022, 'order' => 7],
      ['title' => '@WAVELENGTH RADIO', 'url' => 'https://wavelength.radio', 'link_label' => 'Live', 'category' => 'project', 'description' => 'Interactive internet radio station with real-time audio visualization.', 'tools' => json_encode(['Elixir', 'Phoenix', 'WebSocket', 'WebGL']), 'year' => 2022, 'featured' => 'featured', 'order' => 8],
    ];
    foreach ($works as $work) {
      DB::table('works_entries')->insert(array_merge($work, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Blog Posts ──
    $posts = [
      ['title' => 'What Is Design Engineering?', 'slug' => 'what-is-design-engineering', 'excerpt' => 'Design engineering is a discipline that bridges the gap between design tools and production code.', 'tags' => json_encode(['design-engineering', 'philosophy']), 'published_at' => '2025-06-01', 'order' => 1],
      ['title' => 'Layout Is Computable Data', 'slug' => 'layout-is-computable-data', 'excerpt' => 'Why treating layout as a computation rather than a style declaration changes everything.', 'tags' => json_encode(['layout', 'design-systems', 'compilers']), 'published_at' => '2025-05-15', 'order' => 2],
      ['title' => 'State as a Directed Acyclic Graph', 'slug' => 'state-as-dag', 'excerpt' => 'Most UI state is modeled as a tree. But the most elegant state machines form DAGs.', 'tags' => json_encode(['state-management', 'xstate', 'architecture']), 'published_at' => '2025-04-20', 'order' => 3],
      ['title' => 'The Route Should Explain the System', 'slug' => 'route-explains-system', 'excerpt' => 'A well-designed route structure is self-documenting.', 'tags' => json_encode(['architecture', 'routing', 'design']), 'published_at' => '2025-03-10', 'order' => 4],
    ];
    foreach ($posts as $post) {
      DB::table('blog_posts')->insert(array_merge($post, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Gallery Items ──
    foreach ([
      ['title' => 'Compiler Explorer Screenshot', 'category' => json_encode(['tools', 'ui']), 'year' => 2025, 'description' => 'A compiler explorer interface for design systems.', 'order' => 1],
      ['title' => 'AR Face Filter Demo', 'category' => json_encode(['experiments', 'ar']), 'year' => 2024, 'description' => 'Real-time augmented reality face filter.', 'order' => 2],
      ['title' => 'iPod Emulator Interface', 'category' => json_encode(['experiments', 'ui']), 'year' => 2024, 'description' => 'Faithful recreation of the iPod Classic interface.', 'order' => 3],
      ['title' => 'Typewriter Screenshot', 'category' => json_encode(['tools', 'ui']), 'year' => 2024, 'description' => 'Distraction-free writing environment.', 'order' => 4],
    ] as $item) {
      DB::table('gallery_items')->insert(array_merge($item, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Labs ──
    $labs = [
      ['title' => 'Design Token Compiler', 'slug' => 'design-token-compiler', 'description' => 'Compiles Figma design tokens to production-ready TypeScript, CSS, and SwiftUI code.', 'status' => 'experimental', 'date' => '2025', 'tags' => json_encode(['compiler', 'design-systems', 'typescript', 'swift']), 'order' => 1],
      ['title' => 'WebGPU Shader Playground', 'slug' => 'webgpu-shader-playground', 'description' => 'Interactive WebGPU compute shader environment.', 'status' => 'experimental', 'date' => '2025', 'tags' => json_encode(['webgpu', 'wgsl', 'graphics', 'compute']), 'order' => 2],
      ['title' => 'Rust WASM Creative Coding', 'slug' => 'rust-wasm-cc', 'description' => 'Creative coding toolkit compiled from Rust to WASM.', 'status' => 'beta', 'date' => '2024', 'tags' => json_encode(['rust', 'wasm', 'creative-coding', 'simd']), 'memory_budget' => 64, 'order' => 3],
      ['title' => 'ReScript Layout Engine', 'slug' => 'rescript-layout-engine', 'description' => 'Layout computation engine written in ReScript.', 'status' => 'stable', 'date' => '2025', 'tags' => json_encode(['rescript', 'layout', 'functional', 'compiler']), 'order' => 4],
    ];
    foreach ($labs as $lab) {
      DB::table('lab_entries')->insert(array_merge($lab, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Likes Categories ──
    $likes = [
      ['title' => 'Software I Use Daily', 'items' => json_encode(['Elixir / Phoenix', 'TypeScript', 'Svelte', 'Neovim', 'Ghostty', 'Zellij', 'Obsidian']), 'order' => 1],
      ['title' => 'Design Tools', 'items' => json_encode(['Figma', 'Linear', 'Arc Browser', 'Raycast', 'CleanShot X', 'Screen Studio']), 'order' => 2],
      ['title' => 'Books That Shaped Me', 'items' => json_encode(['A Philosophy of Software Design — Ousterhout', 'The Design of Everyday Things — Norman', 'Structure and Interpretation of Computer Programs', 'Thinking with Types — Sandy Maguire', 'Category Theory for Programmers — Milewski']), 'order' => 3],
      ['title' => 'Music for Deep Work', 'items' => json_encode(['Jon Hopkins', 'Nils Frahm', 'Floating Points', 'Kiasmos', 'Rival Consoles', 'Boards of Canada']), 'order' => 4],
      ['title' => 'Hardware & Tools', 'items' => json_encode(['MacBook Pro', 'Mechanical Keyboard (Topre)', 'Ultrawide Monitor', 'Sony A7C', 'Raspberry Pi Cluster']), 'order' => 5],
      ['title' => 'Podcasts & Essays', 'items' => json_encode(['Future of Coding', 'Stratechery', 'Works in Progress', 'The Gradient', 'Metamuse']), 'order' => 6],
    ];
    foreach ($likes as $like) {
      DB::table('likes_categories')->insert(array_merge($like, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Talks ──
    $talks = [
      ['entry_type' => 'talk', 'title' => 'Design Engineering: Closing the Design-Production Gap', 'year' => 2025, 'month' => 4, 'description' => 'Keynote on treating design as a compiler target.', 'links' => json_encode([['label' => 'Slides', 'url' => '#']]), 'order' => 1],
      ['entry_type' => 'talk', 'title' => 'Layout Is Computable Data', 'year' => 2024, 'month' => 10, 'description' => 'Why layout algorithms should be pure functions of data.', 'links' => json_encode([['label' => 'Video', 'url' => '#'], ['label' => 'Slides', 'url' => '#']]), 'order' => 2],
      ['entry_type' => 'talk', 'title' => 'State Machines for Creative Interfaces', 'year' => 2024, 'month' => 6, 'description' => 'Using XState for complex creative UI flows.', 'links' => json_encode([['label' => 'Video', 'url' => '#']]), 'order' => 3],
      ['entry_type' => 'interview', 'title' => 'The State of Design Engineering', 'year' => 2025, 'month' => 3, 'description' => 'Interview on the emerging role of design engineers.', 'links' => json_encode([['label' => 'Podcast', 'url' => '#']]), 'order' => 4],
      ['entry_type' => 'interview', 'title' => 'Building Tools at the Compiler Level', 'year' => 2024, 'month' => 11, 'description' => 'Why the most impactful design tools operate at the compiler level.', 'links' => json_encode([['label' => 'Article', 'url' => '#']]), 'order' => 5],
    ];
    foreach ($talks as $talk) {
      DB::table('talks_entries')->insert(array_merge($talk, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Minor Entries ──
    $minors = [
      ['category' => 'learned', 'text' => "ReScript's type system is excellent for layout computation — variants map naturally to design decisions.", 'year' => 2025, 'order' => 1],
      ['category' => 'learned', 'text' => 'UnoCSS attributify mode removes the cognitive gap between markup and styles.', 'year' => 2025, 'order' => 2],
      ['category' => 'learned', 'text' => 'Svelte 5 runes ($state, $derived, $effect) are a simpler mental model than React hooks.', 'year' => 2025, 'order' => 3],
      ['category' => 'underrated', 'text' => 'Elixir/Phoenix for serving design system data — LiveView is overkill, REST+JSON works fine.', 'year' => 2025, 'order' => 4],
      ['category' => 'underrated', 'text' => 'Effect/Schema for runtime validation of design token pipelines.', 'year' => 2025, 'order' => 5],
      ['category' => 'overrated', 'text' => "Design tools that don't export structured, machine-readable data.", 'year' => 2025, 'order' => 6],
      ['category' => 'lost', 'text' => 'Hours debugging WebGL shader precision issues across GPU vendors.', 'year' => 2024, 'order' => 7],
      ['category' => 'broken', 'text' => 'npm dependency trees. They keep growing. The tree is now self-aware.', 'year' => 2025, 'order' => 8],
      ['category' => 'confused', 'text' => "Why Vercel's AI SDK has more stars than some compilers.", 'year' => 2025, 'order' => 9],
    ];
    foreach ($minors as $minor) {
      DB::table('minor_entries')->insert(array_merge($minor, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Academia ──
    $academia = [
      ['title' => 'Neural Radiance Fields (NeRF) Reimplementation', 'authors' => 'Stussy Senik (re-implementation)', 'venue' => 'UC Berkeley / Google Research', 'year' => 2020, 'description' => 'Reimplementation of the original NeRF paper.', 'order' => 1],
      ['title' => 'Stable Diffusion from Scratch', 'authors' => 'Stussy Senik (educational re-implementation)', 'venue' => 'Stability AI / LMU Munich', 'year' => 2022, 'description' => 'Step-by-step reimplementation of latent diffusion models.', 'order' => 2],
      ['title' => "Conway's Game of Life GPU Simulation", 'authors' => 'Stussy Senik', 'venue' => 'Independent', 'year' => 2023, 'description' => 'WebGPU-accelerated Conway\'s Game of Life.', 'order' => 3],
    ];
    foreach ($academia as $entry) {
      DB::table('academic_entries')->insert(array_merge($entry, ['created_at' => now(), 'updated_at' => now()]));
    }

    // ── Site Config ──
    DB::table('site_config')->insert([
      'mode' => 'multi-page',
      'section_order' => json_encode(['hero', 'works', 'cv', 'process', 'blog', 'gallery', 'labs', 'talks', 'likes', 'minor', 'academia', 'terminal', 'os', 'gifts', 'hire', 'scratchpad']),
      'nav_mode' => 'sidebar',
      'footer_edition' => 'Edition 1',
      'footer_year' => '2026',
      'created_at' => now(),
      'updated_at' => now(),
    ]);

    // ── Hero Config ──
    DB::table('hero_config')->insert([
      'show_ascii_donut' => true,
      'hero_name_size' => 4.5,
      'hero_name_weight' => 900,
      'created_at' => now(),
      'updated_at' => now(),
    ]);

    // ── Terminal Config ──
    DB::table('terminal_config')->insert([
      'fortunes' => json_encode([
        'The best code is no code at all.',
        'Layout is computable data, not mutable style.',
        'State is a directed acyclic graph — not a tree.',
        'Design is a compiler target.',
        'The route should explain the system, not only describe taste.',
      ]),
      'whoami_output' => 'MENGXUAN "SENIK" ZOU — Design Engineer',
      'packages' => json_encode([
        ['name' => 'svelte', 'version' => '5.0'],
        ['name' => 'xstate', 'version' => '5.14'],
        ['name' => 'effect', 'version' => '3.8'],
        ['name' => 'rescript', 'version' => '12.0'],
        ['name' => 'unocss', 'version' => '0.65'],
        ['name' => 'elixir', 'version' => '1.17'],
      ]),
      'skills' => json_encode([
        ['name' => 'TypeScript', 'level' => 90],
        ['name' => 'Elixir', 'level' => 80],
        ['name' => 'Svelte', 'level' => 90],
        ['name' => 'Rust', 'level' => 60],
        ['name' => 'Design Systems', 'level' => 100],
      ]),
      'created_at' => now(),
      'updated_at' => now(),
    ]);

    // ── OS Config ──
    DB::table('os_config')->insert([
      'icons' => json_encode([
        ['label' => 'README.txt', 'icon' => '📄'],
        ['label' => 'My Computer', 'icon' => '💻'],
        ['label' => 'Works', 'icon' => '📁'],
        ['label' => 'Recycle Bin', 'icon' => '🗑️'],
      ]),
      'desktop_color' => '#008080',
      'created_at' => now(),
      'updated_at' => now(),
    ]);

    // ── Gifts Config ──
    DB::table('gifts_config')->insert([
      'title' => 'Gifts & Contact',
      'manifesto' => 'I believe in design engineering as a craft. The tools we use shape the things we build. If you\'d like to collaborate, commission work, or just say hello — reach out.',
      'call_to_action' => 'Get in touch',
      'contact_email' => 'hello@stussysenik.com',
      'created_at' => now(),
      'updated_at' => now(),
    ]);

    // ── Process Config ──
    DB::table('process_config')->insert([
      'phases' => json_encode([
        ['number' => 1, 'title' => 'Imagine', 'description' => 'Start with the system, not the artifact. Design the pipeline before the output.'],
        ['number' => 2, 'title' => 'Re-Think', 'description' => 'Challenge every assumption. The best solutions come from questioning the problem.'],
        ['number' => 3, 'title' => 'Ship', 'description' => 'Done is better than perfect. Ship early, iterate fast, learn in public.'],
      ]),
      'created_at' => now(),
      'updated_at' => now(),
    ]);

    // ── Feature Flags ──
    DB::table('feature_flags')->insert([
      ['key' => 'ascii_donut', 'enabled' => true, 'category' => 'visual'],
      ['key' => 'ascii_wave', 'enabled' => false, 'category' => 'visual'],
      ['key' => 'velocity', 'enabled' => false, 'category' => 'visual'],
      ['key' => 'pixel_art', 'enabled' => false, 'category' => 'visual'],
      ['key' => 'terminal', 'enabled' => true, 'category' => 'section'],
      ['key' => 'os_desktop', 'enabled' => true, 'category' => 'section'],
      ['key' => 'blog', 'enabled' => true, 'category' => 'section'],
      ['key' => 'gallery', 'enabled' => true, 'category' => 'section'],
    ]);

    // ── Section Registry ──
    DB::table('section_registry')->insert([
      ['section_id' => 'hero', 'label' => 'Home', 'route' => '/', 'order' => 1, 'visible' => true, 'view_mode' => 'default'],
      ['section_id' => 'works', 'label' => 'Works', 'route' => '/works', 'order' => 2, 'visible' => true, 'view_mode' => 'grid'],
      ['section_id' => 'cv', 'label' => 'CV', 'route' => '/cv', 'order' => 3, 'visible' => true, 'view_mode' => 'minimal-list'],
      ['section_id' => 'process', 'label' => 'Process', 'route' => '/process', 'order' => 4, 'visible' => true, 'view_mode' => 'default'],
      ['section_id' => 'blog', 'label' => 'Journal', 'route' => '/blog', 'order' => 5, 'visible' => true, 'view_mode' => 'list'],
      ['section_id' => 'gallery', 'label' => 'Gallery', 'route' => '/gallery', 'order' => 6, 'visible' => true, 'view_mode' => 'grid'],
      ['section_id' => 'labs', 'label' => 'Labs', 'route' => '/labs', 'order' => 7, 'visible' => true, 'view_mode' => 'grid'],
      ['section_id' => 'talks', 'label' => 'Talks', 'route' => '/talks', 'order' => 8, 'visible' => true, 'view_mode' => 'list'],
      ['section_id' => 'likes', 'label' => 'Likes', 'route' => '/likes', 'order' => 9, 'visible' => true, 'view_mode' => 'grid'],
      ['section_id' => 'minor', 'label' => 'Minor', 'route' => '/minor', 'order' => 10, 'visible' => true, 'view_mode' => 'list'],
      ['section_id' => 'academia', 'label' => 'Academia', 'route' => '/academia', 'order' => 11, 'visible' => true, 'view_mode' => 'grid'],
      ['section_id' => 'terminal', 'label' => 'Terminal', 'route' => '/terminal', 'order' => 12, 'visible' => true, 'view_mode' => 'default'],
      ['section_id' => 'os', 'label' => 'OS', 'route' => '/os', 'order' => 13, 'visible' => true, 'view_mode' => 'default'],
      ['section_id' => 'gifts', 'label' => 'Contact', 'route' => '/gifts', 'order' => 14, 'visible' => true, 'view_mode' => 'default'],
      ['section_id' => 'hire', 'label' => 'Hire', 'route' => '/hire', 'order' => 15, 'visible' => true, 'view_mode' => 'default'],
      ['section_id' => 'scratchpad', 'label' => 'Scratchpad', 'route' => '/scratchpad', 'order' => 16, 'visible' => true, 'view_mode' => 'default'],
      ['section_id' => 'about', 'label' => 'About', 'route' => '/about', 'order' => 17, 'visible' => true, 'view_mode' => 'default'],
    ]);
  }
}
