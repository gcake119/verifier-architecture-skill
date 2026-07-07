# Split-Repo Verifier Patterns

Split workspaces need verifier ownership before verifier content. Do not flatten every child repo into one checklist.

## Common Roles

| Repo Role | Typical Verifier Ownership |
| --- | --- |
| Coordination repo | Spectra validation, proposal/design/spec/task consistency, ADR traceability, cross-repo command correctness, evidence completeness. |
| Backend repo | Typecheck, lint, unit tests, integration tests, database migration checks, API contracts, auth/security, background jobs. |
| Frontend repo | Typecheck, component/composable tests, browser smoke, accessibility, responsive layout, user-flow acceptance. |
| Automation repo | Dry-run, fake connector tests, filesystem boundary tests, workflow regression, scheduler or watcher safety. |
| Documentation or manual repo | Link integrity, generated artifact checks, decision traceability, human acceptance checklist. |
| Reference repo | Usually not an SSOT. Use for comparison only unless the user confirms ownership. |

## Boundary Rules

- Put workspace-wide verifier design in the coordination SSOT when one exists.
- Put executable tests in the repo that owns the executable code.
- Put task-to-verifier mapping in the active change artifact.
- Do not require child repos to own ADR or Spectra docs if the workspace already centralizes governance.
- Do not let one child repo's package manager, test runner, or CI maturity define the standard for all others.

## Evidence Pattern

Use an evidence bundle that names the repo, command, result, blocker, and scope:

```text
repo: frontend
verifier: FE-E2E-001 critical user flow smoke
command: pnpm test:e2e -- tests/e2e/<flow>.spec.ts
result: pass
evidence: terminal summary or CI link
blocker: none
scope: changed onboarding flow only
```

When a verifier is blocked by environment readiness, report the blocker separately from product correctness.
