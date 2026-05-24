import { defineConfig, presetUno, presetTypography } from "unocss"
import presetAttributify from "@unocss/preset-attributify"

export default defineConfig({
  presets: [
    presetUno(),
    presetAttributify(),
    presetTypography(),
  ],

  theme: {
    colors: {
      ivory: "oklch(0.985 0.003 95)",
      paper: "oklch(0.97 0.004 95)",
      ink: "oklch(0.12 0.01 95)",
      accent: "oklch(0.52 0.18 22)",
      "accent-warm": "oklch(0.6 0.12 45)",
      muted: "oklch(0.65 0.01 95)",
      "muted-light": "oklch(0.78 0.01 95)",
      border: "oklch(0.88 0.005 95)",
    },
    fontFamily: {
      display: ["Bricolage Grotesque", "system-ui", "sans-serif"],
      body: ["Satoshi", "system-ui", "sans-serif"],
      mono: ["JetBrains Mono", "Fira Code", "monospace"],
    },
    breakpoints: {
      sm: "480px",
      md: "768px",
      lg: "1024px",
      xl: "1280px",
    },
  },

  shortcuts: {
    "text-display": "font-display tracking-tight",
    "text-body": "font-body",
    "text-mono": "font-mono",
    "section-pad": "px-6 lg:px-12",
    "content-max": "max-w-5xl mx-auto",
  },

  rules: [
    [/^border-hairline$/, () => ({ "border-width": "0.5px" })],
  ],

  preflights: [
    {
      getCSS: () => `
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
        html {
          background: oklch(0.985 0.003 95);
          color: oklch(0.12 0.01 95);
          -webkit-font-smoothing: antialiased;
          -moz-osx-font-smoothing: grayscale;
        }
        body {
          font-family: 'Satoshi', system-ui, sans-serif;
          font-size: 1rem;
          line-height: 1.6;
        }
        h1, h2, h3, h4 { font-family: 'Bricolage Grotesque', system-ui, sans-serif; }
        a { color: inherit; text-decoration-thickness: 0.5px; text-underline-offset: 0.2em; }
        ::selection { background: oklch(0.52 0.18 22); color: oklch(0.985 0.003 95); }
        @media print {
          .no-print { display: none !important; }
        }
        pre, code { font-family: 'JetBrains Mono', 'Fira Code', monospace; }
      `,
    },
  ],
})
