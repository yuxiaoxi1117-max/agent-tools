# Poteto field notes

Working notes from lauren (@poteto)'s public posts on prompting and agent
working methods, tracked daily. Each entry records what she posted, what it
changed in this repo, and what was judged an extension of an existing
principle (recorded, not absorbed). Quotes are kept to a phrase or two;
see her X account for the originals.

## Baseline: eight core principles

The starting point for [prompt-forge](../skills/prompt-forge/): amplify the
goal a little delusionally; restate the goal and problem in your own words;
no quick fixes, fix root cause; sprinkle "empirically" and demand proof;
learn the expert vocabulary, you can only ask for what you can name;
unstructured text is a liability; start with nothing, observe failure modes,
codify repeats into skills, lints and structure; keep the tooling minimal
enough to disappear.

## 2026-12-20 — "shift left"

Whenever you find yourself correcting your agent, tell it to "shift left":
fix the instance, then move the check as early as it can go — architecture,
types, lint, tests, CI — and show the check failing without the fix.

- Absorbed into prompt-forge lever 7 (codify repeated failures), which now
  carries the literal phrase "shift left" and the earliest-check order.
- Related earlier post (2026-12-07) on deterministic layers — types, static
  analysis, testing, formal methods, runtime checks, feedback loops, agent
  judgment last — merged into the same ordering rather than kept separate.

## 2026-12-28 — three elemental skills

Her new project runs on three skills: `/design-principles` (durable
principles you use to make decisions), `/project-goals` (how you measure
success of the overall project and its subsystems), and
`/empirical-research` (research new asks against your principles and goals,
empirically checked). Her forecast: in 2027 these three elemental skills may
be enough for agents to work autonomously, once a human has stayed in the
loop long enough to flesh out the principles and goals and evaluate them.
The skill files themselves are not public; only the structure is known.

- This is agent-framework governance, not prompt wording: principles say how
  to decide, goals say whether it worked, empirical research checks every
  new ask against both before acting.
- Absorbed into prompt-forge's forging procedure: for recurring or project
  work, extract the durable decision principles and measurable goals first
  (or leave placeholders to draft), check every new ask against both
  empirically, and keep the human in the loop until they are fleshed out
  and evaluated.

## Extensions noted, not absorbed

- 2026-12-09 — language as agent harness: extends "prune unstructured text".
- 2026-12-12 — rageprompt (parallel versions, swarm, verify empirically):
  a combination of the delusional goal, empirical proof and vocabulary
  levers.
- 2026-12-25 — build the same thing a hundred times: mindset, not a prompt
  technique.
