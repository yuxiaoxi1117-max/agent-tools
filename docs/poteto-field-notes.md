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

## 2026-12-30 — agent org chart: strategy wing, delivery wing, one lander

She posted an org chart for her new project ("we hired an engineering
manager!"): the human approves design and key decisions; below, a
Researcher wing owns strategy and priorities (backlog triage, empirical
research, formalizing requests) and an Engineering Manager wing owns
building, review and landing (general executor, a performance specialist,
and a Lander as the only writer to main). Both wings spawn short-lived
agent swarms as needed. Her reported figures (5,386 commits to main in
seven days, 3 reverts) are self-reported, not independently verified.
The 2026-12-29 stats post is the same project one day earlier:
coordinator project managing two others, light on skills and unstructured
text, heavy on mechanical enforcement — an extension of shift-left,
recorded here rather than absorbed separately.

- Absorbed into building-agent-frameworks as "Split strategy from
  delivery": two wings under the human, persistent managers with
  ephemeral workers, single-writer landing enforced by permissions, and
  specialization by failure mode.
- Source note: x.com returned 403 to the unauthenticated browser on
  2026-12-31; the chart's detail comes from secondary readings of her
  post images (ai-on-x digest, AITOP), cross-checked against each other,
  not from the original post text.

## 2026-12-31 — high-conviction check

She posted a new prompt she is trying: ask the recommender whether they
have high conviction in their recommendations and would stake something
real on the decisions, adding that it is a good question for teammates
too. She reported no results yet.

- Absorbed as its own skill, [conviction-check](../skills/conviction-check/),
  not folded into prompt-forge: the trigger is reviewing recommendations
  already given (by an agent or a person), not forging a prompt. The
  ranking, cutting and falsifier steps are our operationalization; her
  post is the question itself.
- Source note: x.com returned 403 to the unauthenticated browser again on
  2027-01-01; the post text comes from secondary readings (vibeleaderboard
  intel digest, ai-roundup, vsnews timeline), cross-checked against each
  other, not from the original post.
- Same window, recorded not absorbed: 2026-12-31 "unironically used
  Navier-Stokes in a prompt" (expert-vocabulary lever in action), her
  switch of daily driver to Grok 5 and the zero-dependency 3D scenes, and
  2027-01-01 reposts of others' Grok 5 work — model preference and demos,
  not working method.

## 2027-01-01 — performance prompts: limits of physics

She posted her new favorite performance prompts: on hot paths, reject
workarounds and fix root causes, treating caching, timeouts, limits and
caps as a crutch until the code is fast; compute the hardware limit
(bandwidth, cycles, cores, frame time), iterate toward it, keep only
measured gains, and leave cold bugfixes simple. No benchmarks were
reported with the post; it is a recipe, not a result.

- Absorbed as its own skill,
  [performance-optimization](../skills/performance-optimization/), not
  folded into prompt-forge: the trigger is doing or reviewing speed
  work, and the new content beyond the no-quick-fix and empirical levers
  is operational — a computed theoretical ceiling as the target, named
  crutch patterns, and hot/cold triage. The benchmark and CI-gate steps
  are our operationalization.
- Source note: x.com returned 403 to the unauthenticated browser again on
  2027-01-02; the post text comes from secondary readings
  (vibeleaderboard intel digest, llm-digest, todayforai quoting the
  post), cross-checked against each other, not from the original post.

## Extensions noted, not absorbed

- 2026-12-09 — language as agent harness: extends "prune unstructured text".
- 2026-12-12 — rageprompt (parallel versions, swarm, verify empirically):
  a combination of the delusional goal, empirical proof and vocabulary
  levers.
- 2026-12-25 — build the same thing a hundred times: mindset, not a prompt
  technique.
