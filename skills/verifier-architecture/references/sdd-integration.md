# SDD Integration

Insert the verifier stage after Specs and before Tasks:

```text
Proposal
-> Design
-> Specs
-> Verifier Profile
-> Tasks
-> Implementation
-> Review
```

The Verifier Profile translates requirements into verification obligations. It does not implement tests, hooks, or CI by itself.

## What Each SDD Artifact Contributes

| Artifact | Verifier Inputs |
| --- | --- |
| Proposal | User problem, scope, non-goals, rollout constraints, risk level. |
| Design | Architecture boundaries, state transitions, dependencies, data flow, external systems. |
| Specs | Required behavior, scenarios, invariants, acceptance criteria. |
| Tasks | Units of implementation that should reference verifier IDs. |
| ADR | Adopted decisions, rejected alternatives, governance status, evidence expectations. |
| Repo rules | Package manager, test runner, CI policy, SSOT, split-repo ownership. |

## Field Additions

Use these fields when the repo already supports structured artifacts:

- `verifier_ids`: verifier IDs this task must satisfy.
- `evidence_required`: commands, screenshots, reports, or manual review notes required before review.
- `ci_candidate`: whether the verifier should eventually run in CI.
- `manual_review_required`: why human judgment is needed.
- `not_automated_reason`: why a verifier stays manual or advisory.

## Verifier ID Convention

Use stable verifier IDs in tasks, evidence bundles, and review notes:

```text
<scope>-<type>-<number>
```

Examples:

- `PROJECT-TYPE-001`: project-wide typecheck or build verifier.
- `COORD-ARCH-001`: coordination-level architecture or SSOT verifier.
- `FE-E2E-001`: frontend browser smoke verifier.
- `BE-CONTRACT-001`: backend schema, API, or data-contract verifier.
- `TASK-MANUAL-001`: task-specific manual review verifier.

Keep IDs stable after tasks reference them. If a verifier is no longer needed, mark it `not-needed` or superseded instead of reusing the ID for a different obligation.

## TDD Relationship

Use the verifier profile to decide the first failing test:

```text
Verifier Profile
-> choose deterministic verifier for current task
-> write failing unit/integration/e2e/contract test
-> implement smallest passing change
-> rerun mapped verifier bundle
-> collect evidence for review
```

Do not use TDD as a replacement for architecture, product, or security review. Use it to prove the deterministic portion of a verifier.

## Review Relationship

At review time, check:

- Did every task resolve its mapped verifier IDs?
- Were automated verifiers actually run?
- Are blocked verifiers clearly marked with cause and residual risk?
- Did manual review happen where automation is insufficient?
- Does evidence match the repo and change being reviewed?
