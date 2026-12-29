---
name: design-principles
description: "Use when starting or steering a project where the agent will make recurring tradeoff decisions, or when decisions keep getting relitigated. Drafts and maintains the durable principles that decide tradeoffs, so the agent can decide alone and cite why."
---

# Design principles

One of lauren (@poteto)'s three elemental skills: durable principles that
you use to make decisions. Principles say how to decide; goals say whether
it worked; empirical research checks new asks against both.

## The artifact

Keep one `PRINCIPLES.md` at the project root. Each principle is:

- One sentence that decides a real tradeoff ("delete before adding",
  "the leader dispatches, workers execute"), not a value slogan.
- The decision it changed, named concretely. A principle that has never
  changed a decision is decoration; delete it or make it decidable.
- Its exception, if one exists, stated as a condition, not a loophole.

Ten principles is plenty. If two principles always fire together, merge
them; if one never fires, remove it.

## Using it

- Read the principles before any decision with a real tradeoff, and name
  the principle that decided it in the reply or the commit.
- When no principle covers the tradeoff, stop and ask, then write the
  answer back as a new or amended principle. That is how the file earns
  autonomy: the human stays in the loop while principles are thin, and
  steps back as they are fleshed out and evaluated.
- When a principle produces a bad outcome, amend the principle in the same
  change that fixes the outcome, and note the case that falsified it.
- Evaluate periodically: sample recent decisions and check, empirically,
  whether following the principles beat the alternative. Principles that
  cannot be evaluated cannot be trusted with autonomy.
