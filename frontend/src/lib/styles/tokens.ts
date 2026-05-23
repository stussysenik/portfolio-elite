// Design tokens — NYC brands & design communication agency
// Warm editorial palette with terracotta accent

export const tokens = {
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
  spacing: {
    xs: "0.25rem",
    sm: "0.5rem",
    md: "1rem",
    lg: "1.5rem",
    xl: "2.5rem",
    "2xl": "4rem",
    "3xl": "6rem",
    "4xl": "10rem",
  },
  typography: {
    display: "'Bricolage Grotesque', system-ui, sans-serif",
    body: "'Satoshi', system-ui, sans-serif",
    mono: "'JetBrains Mono', 'Fira Code', monospace",
    sizes: {
      xs: "0.75rem",
      sm: "0.875rem",
      body: "1rem",
      lg: "1.125rem",
      xl: "1.375rem",
      "2xl": "1.75rem",
      "3xl": "2.25rem",
      "4xl": "3rem",
      "5xl": "4.5rem",
    },
  },
  borders: {
    width: "1px",
    style: "solid",
    radius: "0",
  },
} as const
