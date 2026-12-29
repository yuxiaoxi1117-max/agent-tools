# AI agent radar

Dated notes on trending AI skills and reusable agent-building experience from
public sources (GitHub, vendor docs, practitioner posts). Each entry says
what is hot, why it matters, and what is reusable here. Third-party skills
are linked and summarized, never copied wholesale; check the license and
read the source before installing anything — skill packs can carry scripts.

Selection bar: real adoption or growth, a reusable method (not just a demo),
and something that changes how we build skills or agents. Star counts are a
snapshot of momentum, not a quality score.

## 2026-12-29 — skills packs own GitHub Trending

December 2026's most-starred new repositories are skill packs, not models
or frameworks. Snapshot from public rankings checked 2026-12-27/28:

| Pack | Scale | Reusable idea |
|---|---|---|
| [mattpocock/skills](https://github.com/mattpocock/skills) | ~359k stars, ~40 skills | Small, composable engineering-craft skills from a working `.agents` folder; adapt them instead of handing a framework the whole process |
| [obra/superpowers](https://github.com/obra/superpowers) | ~344k stars, ~15 skills | A disciplined process as skills: draw out a spec, write a plan, build test-first through subagents that review each task |
| [affaan-m/ECC](https://github.com/affaan-m/ECC) | ~330k stars, hundreds of skills | The opposite bet: a complete agent harness and toolbox — plan before building, test changes, review its own work, keep what it learns |
| [anthropics/skills](https://github.com/anthropics/skills) | ~205k stars, ~20 skills | The official document skills plus the Agent Skills specification itself |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | ~125k stars, 26 skills | Senior-engineer workflows with explicit quality gates; install only the ones you need |
| [NVIDIA/SkillSpector](https://github.com/NVIDIA/SkillSpector) | ~30k stars | Security scanner for third-party agent skills — run it before installing anything new |
| [microsoft/FreeHand](https://github.com/microsoft/FreeHand) | ~13k stars | Minimal harness: one bash tool, ~200-word runtime description; capability from the model plus checks, not scaffolding |

What this means for this repo:

- The format has converged: one `SKILL.md` folder, `name` matching the
  folder, `description` as the trigger. The same file loads in Claude Code,
  GitHub Copilot, Cursor and Codex; only the folders they scan differ
  (`.claude/skills` reaches Claude Code, Copilot and Cursor;
  `.agents/skills` reaches Copilot, Cursor and Codex). Keep frontmatter to
  `name` + `description` for portability.
- Progressive disclosure is the point: metadata always visible, body on
  demand, references only when asked. A skill that loads everything always
  is a bloated system prompt with extra steps.
- Small composable skills beat one mega-pack for a personal collection;
  install packs selectively, never two copies of the same process.
- Treat third-party skills as code: read the source, watch for install-time
  scripts and bundled dependencies, and prefer a scanner pass
  (SkillSpector) before adopting. Inflated install counts are a known
  supply-chain trick in this ecosystem.

Sources: HotSkills.dev awesome-agent-skills (updated 2026-12-28),
selan-ai/top-claude-code-skills (2026-12-27), Aitopkit skills-library
roundup (checked 2026-12-05), Austin AI Club trending repos (2026-12-17),
vendor skill-loading docs compared 2026-12-10.
