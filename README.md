# Agent Tools

A collection of agent skills and tools I use and maintain. Skills live under `skills/`; each is a single `SKILL.md` (plus references where noted) that works with skill-aware agents such as Claude Code and GitHub Copilot: copy the folder into your skills directory, keeping the folder name equal to the skill name.

| Skill | What it does |
|---|---|
| [universal-strategic-intelligence](skills/universal-strategic-intelligence/) | Deep requirement elicitation for ambitious, vague goals: restate before executing, one question at a time, expert-vocabulary rewrite, deepen rather than widen, graded checkable evidence. Also on [Agensi](https://www.agensi.io/skills/universal-strategic-intelligence). Standalone repo: [Universal-Strategic-Intelligence-Skill](https://github.com/yuxiaoxi1117-max/Universal-Strategic-Intelligence-Skill) |
| [prompt-forge](skills/prompt-forge/) | Turn a rough idea, task or draft into one short, copy-ready prompt, applying lauren (@poteto)'s eight principles plus shift-left and the three elemental skills. Also on [Agensi](https://www.agensi.io/skills/prompt-forge-turn-rough-ideas-into-efficient-prompts). Maintained here; the standalone [prompt_forge](https://github.com/yuxiaoxi1117-max/prompt_forge) repo is no longer updated |
| [human-writing](skills/human-writing/) | Rewrite Chinese or English text without AI flavor: cut padding, formulaic rhythm and chat residue while preserving facts, certainty, genre and voice. Adapted from blader/humanizer and op7418/Humanizer-zh (MIT). |
| [in-your-own-words](skills/in-your-own-words/) | Explicit-invocation only: restate the user's goal and problem in your own words before doing anything else. From backnotprop/pstack (upstream cursor/plugins/pstack). |
| [shift-left](skills/shift-left/) | When corrected, fix the instance then add the earliest deterministic check (architecture, types, lint, tests, CI) and show it failing without the fix. From lauren (@poteto)'s "shift left". |
| [design-principles](skills/design-principles/) | Durable tradeoff principles in `PRINCIPLES.md` that the agent cites when deciding. One of @poteto's three elemental skills. |
| [project-goals](skills/project-goals/) | Measurable project/subsystem goals with baselines and guardrails in `GOALS.md`. One of @poteto's three elemental skills. |
| [empirical-research](skills/empirical-research/) | Check every new ask against principles and goals, cheapest falsifying check first, one verdict: adopt / adapt / reject / ask. One of @poteto's three elemental skills. |
| [conviction-check](skills/conviction-check/) | After recommendations or a plan, force a conviction ranking: cut what the recommender will not defend, name the evidence and the falsifier for what survives. From lauren (@poteto)'s high-conviction prompt. |
| [performance-optimization](skills/performance-optimization/) | Make hot paths fast against a computed theoretical limit (bandwidth, cycles, cores, frame time): reject caching/timeout/cap crutches until the code is fast, keep only measured gains, leave cold paths simple. From lauren (@poteto)'s performance prompts. |
| [building-agent-frameworks](skills/building-agent-frameworks/) | Design/build a multi-agent framework on @poteto's principle — text is advice, checks are gates: routing as deterministic code, mandatory dispatch, typed handoffs, strategy/delivery wing split with a single-writer lander, tool readiness, fallback as sequence, ablation evals. |
| [agent-framework-audit](skills/agent-framework-audit/) | Audit and fix a multi-agent framework: leader/worker dispatch, deterministic routing, tool readiness, guardrail tests, and three-way merging an updated variant into an internal one without losing internal-only features. |
| [github-safe-snapshot-publishing](skills/github-safe-snapshot-publishing/) | Publish a local folder to GitHub safely: desensitize and scan before the first push, verify repository visibility, batch large pushes, diagnose 403s. |

## Field notes

[docs/poteto-field-notes.md](docs/poteto-field-notes.md) — dated notes from lauren (@poteto)'s posts on prompting and agent working methods, what each one changed in this repo, and what was recorded as an extension instead of absorbed.

[docs/ai-agent-radar.md](docs/ai-agent-radar.md) — dated notes on trending AI skills and reusable agent-building experience from public sources, with a selection bar and security notes for third-party skills.

## Install

Install every skill at once:

```bash
git clone https://github.com/yuxiaoxi1117-max/agent-tools.git
cd agent-tools
bash scripts/install.sh claude    # or: copilot | cursor | codex | agents | project
```

Or copy a single skill folder into your agent's skills directory, keeping
the folder name equal to the skill name (`~/.claude/skills/` for Claude
Code, `~/.copilot/skills/` for GitHub Copilot, `~/.agents/skills/` shared
by Copilot, Cursor and Codex; `.claude/skills/` inside a repo is read by
Claude Code, Copilot and Cursor).

## How skills get invoked

You do not have to name a skill. Each `SKILL.md` carries a `description`
that acts as the trigger: the agent sees every installed skill's name and
description up front, matches your request against them, and loads the full
instructions only when one fits (progressive disclosure). Naming a skill
explicitly — "use prompt-forge" or a slash command where supported — is
the fallback for when you want a specific one regardless of the match.
That is why descriptions here are written as when-to-use triggers, not
summaries.
