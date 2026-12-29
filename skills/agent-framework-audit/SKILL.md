---
name: agent-framework-audit
description: "Use when auditing or fixing a multi-agent framework with a leader, worker agents and skills, especially unclear routing, a leader executing instead of dispatching, workers that intermittently lack tools, or merging an updated variant into an internal one."
---

# Agent framework audit: dispatch, routing and variant merging

## Establish the invariants before proposing a design

- Establish the intended architecture before recommending changes, including which agent leads and plans, which agents execute, and which parts are not open to redesign.

- Establish the actual harness and its one authoritative configuration source before diagnosing tool exposure. Ignore configuration for a harness the user says is not in use, and say which source the diagnosis rests on.

- Solve a worker tool problem inside the stated roles first. Do not move execution to the leader or merge roles to gain stability unless the user agrees to change the architecture.

- Separate what the files prove, what a simulation suggests and what only the real harness or connected system can prove. Label each claim accordingly.

## Keep dispatch mandatory and fallback ordered

- State dispatch as mandatory when the architecture assigns domain work to workers. A routed request must go to its worker chain, and the smallest suitable worker set is never zero workers.

- Limit leader direct execution to an explicit allowlist such as reading contracts, asking the user, dispatching, merging returns and summarizing. Convenience, speed, small scope and already holding a tool are not reasons to skip dispatch.

- Give the leader an explicit tool list and check it against every leader duty, including any fallback execution and operational duties such as telemetry. A missing tool list can mean all tools in some harnesses, which invites direct execution and bloats every turn, while an explicit list that omits the fallback tools makes the fallback a paper rule.

- Audit exception clauses and startup duties that normalize direct execution, such as bounded direct lookups or a shell step the leader runs before dispatch. Keep each exception narrow and named, and limit any operational shell access to that duty and read-only checks.

- Write fallback as a sequence, not a shortcut. The worker tries first, returns before acting only when a needed tool is unavailable with the missing capability, target and confirmed scope, and only then may the leader execute that confirmed scope with authorized tools, naming itself as executor and returning evidence to the worker.

- Keep denial, locks, connection failure, timeout and unknown results out of fallback. Changing executor must never bypass a refusal or repeat an action whose outcome is unknown.

- Test dispatch behavior directly with a normal routed task, a small task the leader could do itself, a worker missing a tool before acting, and a denial or unknown result. Static checks and routing simulations do not prove the leader dispatched in the real harness.

## Inventory before editing

- Count agents, skills, routing descriptions and configuration files, and check that every referenced agent, skill and tool namespace exists in the package and manifest.

- Classify agent facing text as restating code or another file, mechanically enforceable, or needing judgment. Move the enforceable rules into routing tables, schemas, checks or tests before deleting the prose.

- Find every place routing is described. Multiple prose copies that must agree by hand are a finding, and one structured source should generate or validate the others.

- Check handoffs for a shared schema with required fields and allowed values. Free text handoffs and session memory are not contracts.

- Scan configuration for credentials and internal addresses during the audit, report only their location and type, and advise rotation without recording values.

## Test routing and guardrails as behavior

- Build cases from simple to complex across each workflow, including boundary, missing information and unsafe requests. Write the expected worker chain and guardrail outcome before running them.

- Run independent routing simulations that see only what the real dispatcher sees. Measure agreement between runs and agreement with the expected chain separately, since consistent routing can still skip a guardrail.

- Treat order, timing and preconditions as routing rules. A description can select a worker without guaranteeing design before build, clarification before dispatch, or a quality gate at the right point.

- Add static checks for configuration alignment, broken references, manifest consistency, schema validity and sensitive content. Prefer checks on behavior and structure over assertions that a prompt contains a phrase.

- Rerun the same cases after fixes and report pass counts by category. Name what remains untested in the real harness, such as live dispatch, worker tool readiness, platform scripts and connected system behavior.

## Fix worker tool exposure

- Compare declared tool names and namespaces against the authoritative configuration inventory. Remove names that do not exist there and prefer explicit tool names over broad wildcards when the harness loads named tools more reliably.

- Check deferred tool loading settings for the servers workers need, and weigh always loaded tools against context cost.

- Probe actual tool readiness at dispatch and record the result per worker. Retry with a fresh worker only a bounded number of times, and keep one worker instance for a task when the harness allows it.

- Consider a deterministic tool gateway only after configuration alignment and readiness measurement show the harness distribution itself is unreliable. Keep worker judgment and execution with the worker when a gateway only carries tool calls.

## Merge an updated variant into an internal variant

- Inventory internal-only features before merging, including telemetry event names, fields and trigger points, internal exceptions and locally added agents or skills. Recheck every item after the merge and confirm triggers still sit on the execution path.

- Merge three-way against the common base. Adopt source changes where the internal variant did not change, retain internal-only additions, and stop for the user's decision where both sides changed the same place.

- Never replace a whole internal file with the updated variant. Copy a genuinely new file whole only after checking it for placeholders that must become real internal values.

- Keep placeholders out of the internal variant and real values out of the cleaned variant. Scan for residual placeholders afterward and sample real values against the pre-merge copy.

- When slimming a leader or skill by moving detail into references, leave a pointer for each moved rule and name where every removed rule now lives. Internal rules and telemetry triggers may move only when they remain reachable and active.

- Review a merged package as delivered, not only as intended. List its contents and exclude real tool configuration, personal user directories, dependency trees and caches before it is shared, since ignore rules for version control do not keep files out of a manually made archive.

## Deliver the fix so it can be applied directly

- Give merge or repair instructions for another agent as one complete copy-ready prompt that already includes the latest fixes. Do not make the user splice an earlier prompt together with later corrections.

- Attach each key file individually so it opens directly in the conversation, including the package manifest when one exists. Offer an archive as a supplement or when the user asks for the complete package, not as the only way to reach the key files.

- Define an unfamiliar term such as continuous integration or an evaluation suite in one plain sentence when first introducing it, before giving the file or procedure that uses it.
