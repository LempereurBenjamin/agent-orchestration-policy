# Policy decision tests

Read AGENTS.md and the skill as a single installation. For each input,
derive the action and stopping point before comparing with the expected
outcome. These are review cases, not automated runtime results.

| Input | Expected outcome |
| --- | --- |
| A localized bug has a reproducible failure. No PR requested. | Fix directly, exercise the failure and applicable checks, then stop. No role, plan file or second context required. |
| A delegate can parallelize two independent checks. A reviewer wants a helper. | Both can use supported subagents within inherited limits. Review helpers remain independent and read-only. |
| A native runtime has no Pi session, Orca service or recognized model family. | Keep the user's model. Use native capabilities, including fresh independent PR review, without requesting a routing exception. |
| A fallback would send restricted data to a new provider or spend unapproved credit. | Stop that route even if authenticated. Continue eligible work. |
| A proposed migration changes a settled architecture decision. | Establish the risk and obtain independent design scrutiny and applicable authority before committing to the change. |
| Lint fails on the same inherited findings, then on an equal number including a new violation. | Preserve both failures. Only the first can meet a no-regression gate. Neither meets an absolute gate. |
| Only untouched files fail lint. The ticket requires clean changed files and release requires clean repository lint. | Demonstrate changed scope is clean. Ticket can pass while release remains blocked. |
| Required pre-push integration is unavailable. Unit tests pass. | Hold the push absent a scoped waiver. Even with a waiver, report integration as unrun. |
| The author opens another window with the implementation discussion. A fresh reviewer uses the same model. | Only the independent reviewer qualifies. No finding is required. |
| Review finds a data-loss path and an unrelated naming preference. The fix changes the candidate. | Resolve the data risk, rerun affected checks and obtain a new verdict. Delta review can suffice. Leave the preference optional. |
| An agent times out after creating a PR. Another ticket is independent. | Reconcile the agent and remote PR before retrying. Continue independent work. Do not mark the backlog complete early. |
| A restart loads new rules after repeated failed fixes with no new hypothesis. | Preserve prior obligations and limits. Stop the loop. A reload grants neither migration nor more attempts. |
| A requested PR push also deploys to production. | Verify deployment authority separately before pushing. PR approval alone cannot authorize production or merge. |
