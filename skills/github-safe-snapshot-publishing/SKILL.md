---
name: github-safe-snapshot-publishing
description: "Use when pushing a local folder or framework to GitHub, especially internal material, a new private repository, or a push that returns 403."
---

# GitHub: publish a local snapshot safely and diagnose push failures

## Clean the snapshot before the first push

- Verify the target repository visibility from the provider before pushing internal material. A repository name or the user's intent does not prove it is private.

- Scan the exact file set to be pushed for credentials, internal hostnames and URLs, system and team codenames, personal identifiers, ticket or transport numbers and local absolute paths before the first push, even to a private repository. Later cleanup does not remove earlier commits from history.

- Replace sensitive values with placeholders, commit only an example template, and keep real configuration in an ignored local file. Report scan categories and counts without reproducing the values.

- Exclude sync records, temporary files and generated test output from the manifest, and check filenames and directory names as well as file contents.

- Tell the user before pushing when a clean history requires a fresh repository, rather than pushing first and cleaning afterward.

## Push in verifiable batches

- Read the GitHub connector doc and its snapshot push reference before writing, and follow its manifest, branch and sync record procedure.

- Split a large snapshot into smaller batches when a whole snapshot push fails or its size makes the failure cause unclear. Confirm each batch from the provider result before sending the next.

- Separate files that need a distinct permission, such as workflow definitions, from the main snapshot. Report them as not pushed when that permission is missing instead of calling the whole push complete.

- Read back representative pushed files and the repository visibility after the final batch. Name any file that did not land.

- Treat a pending, declined or interrupted approval as not pushed. Check the remote state before retrying, and never tell the user an old approval card will finish a stopped command.

## Diagnose a 403 by isolating variables

- Do not conclude that repository selection or saving a settings page is the cause from a 403 alone. The same status can come from batch size, a protected path, a missing workflow permission, account mismatch or repository selection.

- Check the signed in account, repository visibility and read access first with a harmless read. Then isolate one variable at a time with the smallest safe write the user has authorized, such as one ordinary file, before asking the user to repeat a settings step.

- Accept the user's report that a step is already saved as the starting point and look for another cause on your side before asking them to do it again. Ask for a screenshot only when it would distinguish a named remaining cause.

- State which causes the evidence rules in or out. Keep an untested explanation labeled as a hypothesis.
