import { cva } from "class-variance-authority"

export const section = cva("section-pad", {
  variants: {
    type: {
      hero: "py-12 lg:py-20",
      works: "py-10 lg:py-16",
      cv: "py-10 lg:py-16 max-w-3xl mx-auto",
      terminal: "bg-ink text-ivory py-0 overflow-hidden",
      os: "bg-ink text-ivory py-0 overflow-hidden",
      process: "py-10 lg:py-16",
      gallery: "py-8 lg:py-12",
      blog: "py-10 lg:py-16 max-w-3xl",
      academia: "py-10 lg:py-16",
      talks: "py-10 lg:py-16",
      labs: "py-10 lg:py-16",
      gifts: "py-10 lg:py-16 text-center",
      minor: "py-8 lg:py-12",
      likes: "py-8 lg:py-12",
      media: "py-8 lg:py-12",
      hire: "py-12 lg:py-20",
      scratchpad: "py-10 lg:py-16 max-w-xl mx-auto",
      minimal: "py-4",
    },
    border: {
      top: "border-t border-border",
      bottom: "border-b border-border",
      both: "border-t border-b border-border",
      none: "",
    },
  },
  defaultVariants: {
    type: "minimal",
    border: "none",
  },
})

export const card = cva("p-5 border border-border bg-ivory", {
  variants: {
    intent: {
      default: "bg-ivory text-ink",
      inverted: "bg-ink text-ivory",
      muted: "bg-paper text-ink",
    },
    size: {
      sm: "p-3",
      md: "p-5",
      lg: "p-8",
    },
    interactive: {
      true: "hover:bg-paper hover:border-accent/20 transition-colors cursor-pointer",
      false: "",
    },
  },
  defaultVariants: {
    intent: "default",
    size: "md",
    interactive: false,
  },
})

export const button = cva("font-mono text-xs tracking-wide uppercase no-underline inline-block border transition-colors", {
  variants: {
    intent: {
      primary: "bg-ink text-ivory border-ink hover:bg-accent hover:border-accent",
      secondary: "bg-transparent text-ink border-border hover:border-ink",
      ghost: "bg-transparent text-muted border-transparent hover:text-ink",
    },
    size: {
      sm: "px-3 py-1.5 text-2xs",
      md: "px-4 py-2",
      lg: "px-6 py-3",
    },
  },
  defaultVariants: {
    intent: "primary",
    size: "md",
  },
})

export const text = cva("font-body", {
  variants: {
    size: {
      xs: "text-xs leading-relaxed",
      sm: "text-sm leading-relaxed",
      body: "text-base leading-relaxed",
      lg: "text-lg leading-relaxed",
      xl: "text-xl leading-snug",
      display: "text-2xl lg:text-3xl font-600 leading-tight",
      hero: "text-4xl lg:text-5xl font-800 leading-none",
    },
    family: {
      body: "font-body",
      display: "font-display",
      mono: "font-mono",
    },
    weight: {
      normal: "font-400",
      medium: "font-500",
      bold: "font-700",
    },
  },
  defaultVariants: {
    size: "body",
    family: "body",
    weight: "normal",
  },
})

export const gridItem = cva("", {
  variants: {
    cols: {
      1: "w-full",
      2: "w-full md:w-1/2",
      3: "w-full md:w-1/2 lg:w-1/3",
      4: "w-full md:w-1/2 lg:w-1/4",
    },
  },
  defaultVariants: {
    cols: 2,
  },
})
