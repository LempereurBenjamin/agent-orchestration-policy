# Compatibility and migration

The distribution contract is a global instruction file and one discoverable
`orchestration-policy` skill. Pi loads the skill via the package manifest or
manual skill directory. Other runtimes can supply the same instructions and
skill through their own context mechanisms.

- Native tools and agents can satisfy the policy directly. If a capability
  is unavailable, choose another authorized method that preserves the
  guarantee. For example, an independent human can review a fixed candidate
  when a fresh agent context is unavailable, subject to project gates.
- When using Orca, follow its injected protocol and installed guide
  (`orca skills get orchestration`) for dispatch, reporting and recovery.
  Observe actual harness limits on nested agents. A delegated task ending
  successfully can still return a blocking review.
- If using Goal or another continuation mechanism, rely on its lifecycle
  and limits. Wait only with a real wake source. Preserve enough state to
  resume safely when continuation is unavailable.

## Existing installations

Old role tables, profile selectors, mandatory execution patterns and
manifest formats are retired for new work. Preserve explicit user constraints
behind old settings. Resolve any ambiguity that affects privacy, billing or
model choice before using an affected route.

Finish active objectives with their original instructions and skill, or
obtain approval to migrate. Keep the old and new revisions identifiable.
Carry forward scope, decisions, outstanding work, limits already consumed,
approvals and evidence. Reconcile live operations before resuming. A package
update alone cannot change an active agreement.

## Verification boundary

With Pi 1.10.0, an offline RPC `get_commands` check can verify that the local
package exposes `skill:orchestration-policy`. Orca 1.4.308 exposes its guide
through the command above. These checks cover discovery only. They do not
establish live dispatch, nested execution, provider billing, Goal wake-up
or model compliance. Verify those capabilities in the target environment
when relying on them.
