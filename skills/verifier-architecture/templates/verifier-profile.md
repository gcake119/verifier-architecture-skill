# Verifier Profile

## Scope

- Repo / workspace:
- Change / feature:
- SSOT artifacts:
- Non-goals:

## Verification Inventory

Summarize existing verification by repo and layer. Link to commands, configs, CI jobs, hooks, or manual review conventions.

## Risk Map

| Risk | Source artifact | Failure mode | Required verifier |
| --- | --- | --- | --- |
|  |  |  |  |

## Verifier Layers

### Verifier ID Convention

Use stable IDs so tasks, evidence, and review notes can refer to the same verifier over time.

- Format: `<scope>-<type>-<number>`, for example `PROJECT-TYPE-001`, `FE-E2E-001`, or `BE-CONTRACT-001`.
- Scope should name the owning repo, layer, or feature area: `PROJECT`, `COORD`, `FE`, `BE`, `AUTO`, or a repo-specific prefix.
- Type should describe the verifier family: `TYPE`, `UNIT`, `INT`, `E2E`, `CONTRACT`, `SEC`, `ARCH`, `MANUAL`, `ACCEPT`.
- Do not renumber IDs after review has started. Mark obsolete verifiers as superseded or not-needed with a reason.

### Project Verifiers

| ID | Verifier | Owner | Command or review method | CI candidate | Evidence |
| --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |

### Feature Verifiers

| ID | Feature | Verifier | Why needed | Evidence |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

### Component Verifiers

| ID | Component | Verifier | Trigger condition | Evidence |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

### Task Verifiers

| Task | Verifier IDs | Required before implementation | Required before review |
| --- | --- | --- | --- |
|  |  |  |  |

## Manual Review

List review points that should remain human judgment.

## Rollout

- Adopt immediately:
- Pilot first:
- Defer:
- Not worth automating:
