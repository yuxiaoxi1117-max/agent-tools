---
name: performance-optimization
description: "Use when making code, a query, a pipeline or a UI faster, or when reviewing a performance fix: compute the theoretical limit first, reject workaround crutches on hot paths, keep only measured gains, and leave cold paths simple. From lauren (@poteto)'s performance prompts."
---

# Performance optimization

Do the hard, right thing on hot paths; keep cold paths simple. "Faster"
is a measured gap to a computed limit, not a feeling and not the first
working result.

## Triage first

- Classify the path as hot (runs constantly, at scale, or inside a frame /
  latency budget) or cold (rare, small, or one-off) from a profile or call
  counts, not from intuition.
- Cold paths get the simple fix and stop. Do not spend hot-path effort
  where it cannot pay back.

## Compute the limit before optimizing

- State the theoretical ceiling in the units that bind: memory bandwidth,
  cycles per item, cores, frame time, I/O throughput, or round trips.
- Report current performance as a fraction of that ceiling. The gap is
  the target; a delusional-sounding goal ("100x") is only useful once it
  is checked against the ceiling.
- If the ceiling cannot be computed, say which input is missing and
  measure that first instead of guessing a target.

## Reject crutches on hot paths

- Caching, timeouts, limits and caps are a crutch until the underlying
  code is fast: they hide slowness by reusing an old answer, giving up,
  or refusing work.
- A crutch may ship only as a labeled stopgap with the root-cause fix
  named and tracked, never presented as the performance fix itself.
- Prefer the invasive root-cause change over the workaround; report what
  changed and why.

## Keep only measured gains

- Benchmark before and after on the same workload, same machine class,
  repeated enough that noise is smaller than the claimed gain.
- Keep a change only if the measurement improves; revert or drop changes
  that merely feel faster. Report the numbers, not adjectives.
- Iterate toward the ceiling while gains are real; stop when the
  remaining gap is explained (e.g. bound by a different resource) rather
  than when the first improvement lands.

## Make it stick

- Codify the win as a check: a benchmark or budget assertion in tests or
  CI that fails on regression, at the earliest layer that can run it.
- Record the ceiling, the baseline and the final number where the next
  optimizer will find them, so the gap stays visible.
