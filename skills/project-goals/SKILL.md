---
name: project-goals
description: "Use when defining how a project or subsystem measures success, setting targets before optimization work, or reporting whether a change actually helped. Produces measurable goals with baselines and guardrails instead of vibes."
---

# Project goals

One of lauren (@poteto)'s three elemental skills: how do you measure
success of the overall project and its subsystems? Goals say whether it
worked; principles say how to decide; empirical research checks new asks
against both.

## The artifact

Keep one `GOALS.md` at the project root. Each goal states:

- The metric and exactly how it is measured, so two people (or two agents)
  get the same number.
- The current baseline, measured, with its date. No baseline, no goal —
  measure first.
- The target and the date or milestone it applies to.
- The guardrail: what must not get worse while chasing this metric, and
  its limit. A speed goal without a quality guardrail buys speed with
  breakage.

Cover the whole project and each subsystem that can fail independently.
Subsystem goals exist so a local win cannot hide a global loss.

## Using it

- Before optimization or refactor work, name the goal it serves and record
  the baseline. After, report before/after numbers with the guardrail,
  empirically — "faster" without numbers is not a result.
- When a new ask arrives, check it against the goals: which metric should
  move, which guardrail could it break, and what measurement would prove
  it helped. No measurable effect means it is a preference, and should be
  labeled as one.
- Retire goals that are met or no longer matter; a stale target quietly
  distorts decisions. Keep the history so trends stay readable.
