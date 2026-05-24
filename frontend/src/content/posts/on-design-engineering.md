---
title: On Design Engineering
date: 2026-05-15
tags: [design-engineering, philosophy]
excerpt: A discipline that doesn't quite exist yet — and that's precisely the point.
---

## On Design Engineering

A discipline that doesn't quite exist yet — and that's precisely the point.

---

Design engineering sits in the uncomfortable space between disciplines. It's not product design, though it shapes products. It's not software engineering, though it ships code. It's not brand strategy, though it defines how companies express themselves.

**Design engineering is the practice of building the tools, systems, and infrastructure that make design work.**

Consider a brand identity. Traditionally, this is delivered as a PDF guideline document — a static artifact that describes how things *should* look. A design engineer delivers the same identity as a living system: a component library, a token architecture, a set of constraints encoded in code. The brand doesn't just look right in mockups — it **cannot** look wrong in production.

Here's a simple design token definition:

```typescript
// Design tokens encoded as code constraints
const brand = {
  colors: { ink: "oklch(0.12 0.01 95)", accent: "oklch(0.52 0.18 22)" },
  type: { 
    scale: (n: number) => `clamp(1rem, ${0.25 + n * 0.15}vw, ${1 + n * 0.25}rem)`,
    leading: 1.6
  },
} satisfies BrandSystem
```

### Why it matters now

Three trends make design engineering urgent:

1. **AI-generated design is flooding the market.** The only defensible moat is craft — the kind of obsessive, detail-oriented work that can't be prompted into existence.

2. **Brands are software.** Every company is a technology company now. Their primary touchpoints are digital. Design that stops at the Figma file leaves the most important part of the experience un-designed.

3. **Complexity is accelerating.** Design systems, design tokens, multi-platform consistency, accessibility at scale — these aren't "nice to haves." They're table stakes, and they require engineering rigor.

The mathematical relationship between design quality and implementation fidelity follows an inverse square law. The further the designer sits from production code, the faster quality degrades:

$$Q(d) = \frac{c}{d^2}$$

Where $Q$ is perceived quality, $d$ is the distance (in handoffs) between designer and production, and $c$ is the craft constant.

### What we do

At Stüssy Senik, design engineering means:

- Writing compilers that generate brand-consistent UI from design tokens
- Building design tools that encode taste as constraint systems
- Creating generative identity systems that produce infinite coherent variations
- Shipping production code that renders exactly as designed, every time

It's not glamorous work. It happens in terminal windows and CI pipelines. But when it's done right, it makes everything else possible.

---

*This is the first in a series on design engineering practice. :rocket: Follow along for more.*
