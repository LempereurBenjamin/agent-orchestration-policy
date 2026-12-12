# Agent execution policy

Work directly by default. Use native agents, Pi, Orca or another authorized
runtime when it helps. The policy defines what must hold at delivery and
leaves execution choices to the agent.

[AGENTS.md](AGENTS.md) provides the everyday instructions.
[The skill](skills/orchestration-policy/SKILL.md) covers consequential work,
independent review, evidence and recovery. No routing profile or companion
extension is needed.

For example, “Fix the parser and run its tests” can stay in one context.
“Open a PR for the fix” also calls for independent review of the final change
and verification of the published PR. Human merge approval remains separate.

## Install in Pi

Choose a reviewed Git commit or release tag. Replace the placeholder below.

```sh
pi install git:github.com/LempereurBenjamin/agent-orchestration-policy@<reviewed-tag-or-commit>
pi list
```

The package exposes only the skill. Locate the checkout with `pi list`,
run `scripts/verify-policy.sh` there and merge its `AGENTS.md` guidance into
`~/.pi/agent/AGENTS.md` by hand. Preserve unrelated local instructions.
Restart Pi and confirm the skill is discoverable.

For manual installation, clone the reviewed revision separately and link
its `skills/orchestration-policy` directory at
`~/.pi/agent/skills/orchestration-policy`. Apply the same global instructions.
Use one installation method at a time.

## Upgrade or roll back

Select the desired reviewed revision through Pi package management or in the
manual clone. Update the global instructions and skill together. **Replace
the previous policy section** so old worker prohibitions, routing requirements
and references do not survive alongside the new instructions. Repeat the
installation checks. Keep the prior revision available for active work.

See [compatibility and migration](COMPATIBILITY.md), [contributing](CONTRIBUTING.md)
and [security](SECURITY.md).
