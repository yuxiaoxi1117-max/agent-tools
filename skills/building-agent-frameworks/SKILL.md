---
name: building-agent-frameworks
description: "Use when designing, building or restructuring a multi-agent framework — leader/worker orchestration, routing between agents and skills, tool access per agent, or harness configuration. Applies the principle that whatever code can enforce, prose should not merely advise."
---

# Building agent frameworks

The governing principle, from lauren (@poteto)'s agent-working method:
**text is advice, checks are gates.** Every rule of the framework should
live at the earliest layer that can enforce it — architecture, types,
deterministic routing code, lint, tests, CI — and prose instructions are
the last resort, kept only for judgment that cannot be mechanized.

## Establish invariants before designing

- Restate the goal and the real problem in your own words; confirm before
  building. Separate what the user mandated (architecture splits, harness,
  non-negotiables) from what is open to redesign, and never silently
  collapse a mandated split for convenience.
- Write the durable decision principles and measurable goals first
  (see design-principles and project-goals): routing accuracy, tool
  readiness, latency, cost — with baselines, or the framework cannot be
  evaluated later.

## Routing is code, not prose

- Routing decisions belong in a deterministic table or function that tests
  can cover, with exactly one source of truth. The leader reads the
  contract; it does not re-derive routes from paragraphs duplicated across
  agent files.
- Dispatch is mandatory where the architecture says so: the leader plans,
  assigns and accepts; workers execute. A leader that executes domain work
  because it is faster or has the tools has broken the framework, however
  good the output.
- Handoffs are typed contracts — inputs, outputs, evidence required,
  failure shape — not free-text summaries the next agent must interpret.
- Parallelize independent work explicitly in the routing contract, not by
  hoping the leader notices.

## Split strategy from delivery

- At scale, split the org into two wings under the human: a strategy wing
  (priorities, backlog triage, empirical research, formalizing requests
  into actionable specs) and a delivery wing (building, review, landing).
  The human approves design and key decisions only; everything else is
  delegated or mechanized.
- Managers are persistent; workers are ephemeral. Each wing spawns
  short-lived swarms per task instead of keeping a standing team of
  named agents whose context rots.
- Exactly one role writes to the protected branch (a "lander"): executors
  propose, the lander merges after gates pass. Enforce single-writer in
  permissions or branch protection, not in prose.
- Specialize by failure mode, not by seniority: a performance specialist
  owns performance work end to end, general executors own the rest, and
  the routing table decides which queue a task enters.

## Tools are readiness, not hope

- Each agent declares its tools explicitly; wildcards hide missing-tool
  failures until runtime.
- Probe tool readiness before dispatch where the harness allows it. A
  worker that intermittently lacks tools is a configuration defect, not a
  prompting problem.
- Fallback is a sequence, not a shortcut: the worker tries first; only
  pre-action tool unavailability returns to the leader with the missing
  capability, target and scope; the leader then executes the confirmed
  scope and names the executor. Denial, locks, timeouts and unknown
  results never trigger fallback — they are outcomes, not absence.

## Prove it, then codify

- Build the eval before tuning the prose: routing cases from simple to
  complex, guardrail cases, and a blinded ablation — remove a rule and
  measure whether behavior changes. A rule whose removal changes nothing
  is deleted, not kept for safety.
- Report pass rates, failures and unverifiable parts separately. Local
  static checks passing is not online behavior verified; label what the
  environment cannot prove.
- Every repeated failure shifts left into the earliest check that catches
  it (see shift-left), and the prose warning it replaces is deleted.
- Keep agent-facing text minimal enough to disappear: if a line would not
  change behavior, it is unstructured-text liability. Prefer a structure,
  an example or a checklist over a paragraph, one sentence per rule.

## Merging variants

When an updated framework merges into an internal variant, merge three-way
against the common base, inventory internal-only features (including
telemetry names, fields and trigger points) before and after, and stop for
a human decision where both sides changed the same place. Details in
agent-framework-audit.
