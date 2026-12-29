---
name: in-your-own-words
description: "Use only when explicitly invoked: restate, in your own words, what the user's goal is and what problem they are trying to solve, before doing anything else."
---

# In your own words

Source: backnotprop/pstack, `skills/in-your-own-words/SKILL.md` (upstream: cursor/plugins/pstack), Pure Markdown, no scripts.

## When to apply
Only when the user explicitly invokes it — `/in-your-own-words`, or asks in so many words to restate their goal/problem back to them （用你自己的话复述我的目标/问题）. The original skill sets `disable-model-invocation: true`, so do not auto-trigger it on ordinary tasks. For vague or ambitious goals, the universal_strategic_intelligence protocol already includes a restatement step; this skill is the standalone, on-demand version.

## What to do
Restate in your own words what you think the user's goals are and what problem they're trying to solve.

- Use your own phrasing, not an echo of the user's wording — the point is to expose your understanding so the user can correct it.
- Keep it to the goal and the underlying problem; do not start executing, proposing solutions, or asking follow-up questions unless the user asks.
- Reply in the user's language.
