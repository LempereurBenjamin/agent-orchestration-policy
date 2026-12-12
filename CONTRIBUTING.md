# Contributing

Keep routine guidance in AGENTS.md and conditional guidance in the skill.
Describe the failure a new rule prevents. Prefer a decision scenario over a
check that locks in wording. Update compatibility notes for installation or
runtime changes. Keep credentials, sessions and other runtime state local.

Run `scripts/verify-policy.sh` (Bash, Git and Node.js) and `git diff --check`.
Walk through [the scenarios](tests/scenarios.md) against both instruction
files. Independently review the final candidate before delivering a PR.

Use Git commits and immutable annotated vMAJOR.MINOR.PATCH tags as bundle
identities. Match package.json to the release tag. Breaking contracts require
a major release, compatible additions a minor and fixes a patch. Keep version
markers out of agent instructions.
