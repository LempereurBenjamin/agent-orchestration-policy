---
name: orchestration-policy
description: Guide engineering work through independent PR review, consequential decisions, complex acceptance gates or recovery after interruption.
---

# Execution and assurance

Use the request and existing project evidence as the plan when they suffice.
Work directly by default. Choose the simplest effective method, including
native delegation or orchestration. No particular harness, model, execution
graph or process document is required unless the task or environment demands it.

## Protect the outcome

Distinguish what the user requested, which ticket owns it, what approved
requirements say and what the system actually does. Establish the relevant
scope, invariants and required proof before changing behavior. Record only
what others or a future session will need. Get independent design scrutiny
before committing to a materially risky or difficult-to-reverse approach.

Revisit settled decisions only for changed requirements, contradictory
evidence or credible material risk. Explain the impact and obtain authority
for changes to scope, architecture commitments or acceptance. Keep adjacent
findings separate. Avoid speculative complexity unless a realistic failure
justifies the cost and the user agrees. Never defer a credible in-scope security or data-loss
blocker as unrelated work.

## Use available capabilities

Keep the user-selected primary model. All agents, including reviewers and
their delegates, can parallelize, spawn subagents and use orchestration where
supported. Choose models and tools for the work within authorized runtime,
data handling, cost and resource limits. Verify effective behavior when a
constraint depends on it, including on fallback. Credentials or available
credit alone do not authorize a new provider, data transfer or charge.

Share the outcome, boundaries and evidence needed for the assignment.
Coordinate overlapping writes and isolate concurrent changes where needed.
Delegation cannot enlarge permissions or weaken independence. Follow the
harness's lifecycle and supervision rules. Account for delegated results and
outstanding work before claiming completion.

## Establish evidence

Exercise the actual changed behavior and credible failure modes. Prefer a
focused regression test for a defect. Avoid tests that only confirm a mock
or duplicate the implementation. Expand checks for wider impact or required
gates. Run mandatory checks at the required stage, including any pre-push
integration journey. Static checks cannot establish runtime behavior.

Tie validation and review to the repository, base and exact integrated commit
or immutable snapshot. After changes, rerun affected checks and retain earlier
evidence only where it still applies. Preserve raw results.

- Apply the agreed acceptance rules even when a check fails. For inherited
  debt, compare corresponding findings against a comparable baseline or
  demonstrate the required changed scope is clean. Equal counts alone prove
  nothing. Only an applicable no-regression or changed-scope rule can accept
  such debt. An absolute gate still requires a clean result.
- Missing, stale or inconclusive proof leaves a required gate open. Only an
  authorized, scoped waiver can excuse it. Preserve the actual result, reason,
  risk, approval and remaining obligation. Other gates still apply.

## Independent review

Before delivering any PR, and wherever else required, obtain a verdict on
the exact final candidate from a reviewer who did not produce it. Use a
fresh context independent of the implementation discussion. Supply the
requirements, stable candidate and relevant evidence. A native reviewer
using the same model can qualify. Self-review cannot.

Reviewers and their helpers stay read-only and independent of the authors.
Assess correctness, scope, regressions, credible risks and required proof in
proportion to impact. Explain blockers with evidence, the affected obligation
and a concrete failure or proof gap. A clean verdict is valid. Preferences
and unrelated improvements do not require correction. If independent review
is unavailable, report the unmet gate.

Resolve blockers. A narrow fix can receive a delta review covering affected
invariants and retained evidence, with a verdict on the new candidate.
Never carry approval forward automatically or repeat a valid review without
cause. A finished review with unresolved blockers leaves acceptance open.

## Recover and finish

After an interruption or ambiguous result, inspect actual work, live agents,
repository and external state before replaying actions. A timeout does not
prove termination. Preserve progress, approvals, limits and failure history
across retries, handoffs and restarts. Keep active work on its original
policy unless migration is approved. Reconcile changed obligations and
recheck invalidated evidence when migrating.

Stop unproductive retries when the same problem persists without new evidence
or a credible new approach. Respect applicable limits. Reassess the cause,
seek a material decision if needed or report the blocker. Never weaken a
test or acceptance rule to finish.

For multiple deliverables, track dependencies and verified outcomes in
existing state. Keep the agreed backlog bounded. Continue independent work
when one item is blocked. Confirm requested external results and disclose
outstanding work. Distinguish ticket acceptance, merge readiness, release
readiness and actual deployment. A reviewed PR awaiting human approval can
satisfy a PR request while a separate release gate remains open.
 Stop once the requested work and its gates are met.
