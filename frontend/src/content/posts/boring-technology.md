---
title: The Case for Boring Technology
date: 2026-04-28
tags: [engineering, strategy]
excerpt: Choose the tool that's most likely to still work in ten years — not the one that's trending this week.
---

## The Case for Boring Technology

Choose the tool that's most likely to still work in ten years — not the one that's trending this week.

---

Every technology choice is a bet on the future. When we choose a framework, a database, or a programming language for a client project, we're making a prediction about what will still be maintained, documented, and hireable in 2036.

The tech industry has a pathological relationship with novelty. The average JavaScript framework has a half-life measured in months. The average database hype cycle burns through three "paradigm shifts" before the first one's migration is complete.

**Boring technology is a strategic advantage.**

### What "boring" actually means

Not outdated. Not unmaintained. **Proven.**

- PostgreSQL has been in active development since 1996. It will be here in 2036.
- PHP powers 75%+ of the web and has survived every "PHP is dead" prediction since 2004.
- HTML, CSS, and vanilla JavaScript from 2015 still render perfectly in every browser.

Here's the boring tech survival heuristic in code:

```typescript
function shouldUse(tech: Technology): boolean {
  const boring = tech.age > 10          // Been around
    && tech.committers > 50             // Many maintainers
    && tech.stackoverflowQuestions > 10000  // Deep knowledge base
    && !tech.maintainer.hasVCBacking    // No rug pull risk

  if (boring) return true
  
  // You can use new tech, but you need a real justification
  return tech.solves.newProblemClass    // Actually novel problem
    && tech.maintainer.hasTrackRecord   // Proven team
    && !tech.requiresTotalRewrite       // Incrementally adoptable
}
```

Boring technologies have:

- **Deep documentation** — not just API references, but decades of Stack Overflow answers, conference talks, and books
- **Predictable failure modes** — when something breaks, someone else has already fixed it and written about it
- **Large talent pools** — you can hire for boring skills without competing with FAANG for the hot-new-thing specialists
- **No rug pulls** — the maintainer won't pivot to AI and abandon the project

### When to reach for novelty

We're not Luddites. New tools exist for a reason. The rule is: **reach for novelty when the boring option genuinely cannot solve the problem.**

Some problems are actually new. WASM opens possibilities that didn't exist before. AI-assisted tooling changes workflows in fundamental ways. These are worth the risk.

The formula for technology risk:

$$\text{Risk} = \frac{\text{Novelty}}{\text{Community Size}} \times \text{Bus Factor}$$

Where a high bus factor (few maintainers) multiplied by novelty over community support gives you the probability of a failed bet.

But "I want to try it" is not a business case. "It's what everyone's using now" is not a technical argument. If PostgreSQL can store your data and HTML can render your pages, you don't need a justification for keeping it simple.

**The burden of proof is on the new thing.** :warning:

---

*Part of our engineering philosophy. We apply this thinking to every client engagement.*
