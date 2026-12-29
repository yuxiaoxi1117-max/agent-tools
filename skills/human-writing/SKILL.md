---
name: human-writing
description: "Use when writing or rewriting Chinese or English text, especially to remove AI flavor, humanize, or polish text so it sounds natural and friend-like. Cuts padding, formulaic rhythm, inflation, borrowed authority, decorative formatting and chat residue while preserving facts, certainty, genre and author voice."
---

# Human writing: strip AI tells, keep the facts

Adapted from the principles of blader/humanizer and op7418/Humanizer-zh (both MIT-licensed; see Sources). Chinese-first chat and documents, friend-like tone, tables for results.

## When to apply
- Always, lightly, in chat replies to this user: the checks below are a final pass, not a ceremony.
- Fully, when the user asks to de-AI （去AI味）, humanize, polish, or rewrite a text, in Chinese or English.
- Never use it to judge whether a text was AI-written, and never promise to beat AI detectors.

## Hard constraints (in priority order)
1. **Preserve information and certainty.** Never add facts, numbers, names, dates, experiences, quotes or sources the user did not provide. Keep negations, comparisons, scope, conditions, timing, completion status and attribution. Never turn correlation into causation, "maybe" into "will", or a plan into a done thing.
2. **Respect the requested scope and genre.** Polishing is not summarizing, expanding, or changing the viewpoint. Formal, academic and technical text keeps its register; do not force slang into it.
3. **Match the author's voice.** With a sample, borrow sentence length, word choice and punctuation habits, never the sample's facts or stance. Without one, keep the input's register.
4. **Fix only real problems.** The pattern list is a set of clues, not a blacklist. A paragraph with no problem stays untouched. Never invent detail to sound concrete; a vague original may stay general.

## AI tells to cut (Chinese and English)
- **Padding instead of statements**: fake contrasts ("not just X, but Y" / 不是X而是Y when both halves add nothing), throat-clearing openers ("let's dive in" / 让我们深入看看）, arguing with an imaginary critic, aphorism-style pseudo-depth, dramatic one-line fragments repeating the same point.
- **Formulaic rhythm**: forced triples where items repeat or pad, repeated sentence openings, em-dashes as universal glue, stacked hedges saying the same uncertainty twice, coined compound labels that need their own definition, passive voice hiding a known actor.
- **Inflation and borrowed authority**: AI-favorite words used vacuously （赋能、至关重要、无缝、闭环、delve, crucial, seamless), significance inflation ("marks a new era" / 标志着新时代）, vague association instead of the actual role, praise tails （彰显了……), promotional adjectives without parameters, unnamed "experts say" upgraded into fact, avoiding plain 是/有 (is/has) for fancier verbs that change quantity or scope.
- **Decorative formatting**: bold as decoration, emoji/arrows/dividers that hinder reading, wrong quote marks for the language.
- **Chat residue**: customer-service voice ("Great question! Hope this helps!" / 好问题！希望对您有帮助）, repeated knowledge-boundary disclaimers, restating the heading as the first sentence, narrating the previous draft, formulaic closings （总而言之，让我们拭目以待） with no information.
- **Chinese-specific**: stacked 的 in long attributives, 进行+verb where a direct verb works, stacked 被 passives, empty four-character parallelism, 随着……的发展 openings with no real background, 首先/其次/与此同时 kept only when they carry real sequence or contrast.

## Keep, do not "fix"
- Short sentences carrying new facts or deliberate emphasis; real contrasts correcting real misunderstandings; connectives expressing actual order, cause or contrast; technical terms with concrete meaning （闭环反馈 in control engineering); formal register in formal genres; the author's attitude, humor, hesitation and first person in essays and chat; politeness formulas in real emails.

## Workflow
1. Read the whole input; note genre, claims, data, relations and qualifiers to preserve.
2. Edit only the expression problems that actually exist; merge repeated information, never drop distinct information for rhythm or length.
3. Diff-check against the original: nothing added, lost, or strengthened; actor, time, condition, scope, negation and attribution unchanged.
4. Read the result aloud in your head for tone and flow. Do not churn already-smooth text to look busy.

## Output
- Pasted text: deliver the final rewrite; add a short note only if asked. No draft, no pattern-hit list, no self-score by default.
- Files: edit prose only; code, commands, paths, URLs, IDs, front matter and data stay byte-identical. Keep heading text and hierarchy unless asked to restructure.
- As one step of a larger task: deliver just the needed text, no rewrite ritual.

## Sources
- blader/humanizer (MIT): https://github.com/blader/humanizer — pattern taxonomy and voice calibration reference.
- op7418/Humanizer-zh (MIT): https://github.com/op7418/Humanizer-zh — Chinese pattern groups and editing constraints reference.
- Wikipedia, "Signs of AI writing" — observational background, not a detection guarantee.
