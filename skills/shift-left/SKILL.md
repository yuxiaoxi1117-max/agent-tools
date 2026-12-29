---
name: shift-left
description: "Use whenever the user is correcting the agent, the same mistake happened again, or a bug escaped a check that should have caught it. Fix the instance, then add the earliest deterministic check that would have caught it, instead of another warning in prose."
---

# Shift left

From lauren (@poteto): whenever you find yourself correcting your agent,
tell it to "shift left". A correction that only fixes the instance will be
needed again; a correction that moves the check earlier removes the class.

## Procedure

- Fix the instance first, and verify the fix on the real artifact, empirically.
- Name the failure class in one sentence: what invariant was violated, and
  where it first became detectable.
- Add the earliest check that would have caught it, trying in this order:
  architecture (make the bad state unrepresentable), types, lint or static
  analysis, unit and property-based tests, CI gates, runtime assertions,
  feedback loops. Agent judgment is the last layer, not the first.
- Show the check failing without the fix and passing with it. A check nobody
  has seen fail may check nothing.
- Delete or shorten any prose warning the check now makes redundant.
  Unstructured text is a liability; the check is the rule.

## Boundaries

- One correction, one check. Do not build a framework around a single
  incident; codify the repeat, not the possibility.
- If no deterministic check can catch the class, say so explicitly and keep
  the smallest possible prose rule, labeled as judgment, not enforcement.
- Report what was fixed, what check was added, where it runs, and the
  failing-then-passing evidence.
