---
name: verifier-architecture
description: Design project-specific Verifier Architecture and Verifier Profiles for Spec Driven Development before implementation. Use when the user asks to add a verifier stage, create verification standards, map Proposal/Design/Specs/Tasks to tests and review gates, audit existing repo verification, design quality gates for a repo or split workspace, or produce a no-code architecture-first verification proposal.
---

# Verifier Architecture

## Overview

Use this skill to design a repo-specific verification layer before implementation. The goal is not to add documents for their own sake, but to make verification explicit, traceable, and usable by both humans and AI agents.

## Operating Rules

- Stay architecture-first until the user explicitly approves implementation.
- Do not assume existing tests equal a formal verifier layer.
- Treat repo-local sources of truth as authoritative: repo rules, Spectra artifacts, ADRs, design docs, package scripts, test configs, and CI definitions.
- In split workspaces, analyze each child repo separately before proposing shared gates.
- Prefer established verification terminology: V&V, quality gates, shift-left testing, traceability, test strategy, policy as code, architecture fitness functions, CI evidence, and release readiness.
- Produce project-specific verifier profiles. Do not apply every verifier to every layer.

## Workflow

1. Confirm scope

   Identify whether the request targets a whole repo, split workspace, Spectra change, feature, component, or task set.

2. Read the verification surface

   Load relevant repo rules and SSOT files first. Then inspect current scripts, test directories, config files, hooks, and CI. For code discovery, use graph tools first when available, then direct file reads for configs and docs.

3. Inventory existing verification

   Classify what already exists: typecheck, lint, unit tests, integration tests, browser/e2e tests, schemas, API contracts, migrations, hooks, CI, security checks, manual review, release evidence, and repo-specific gates.

4. Identify missing verification

   Link gaps to concrete failure modes, not generic best practice. Examples: state drift, schema mismatch, permission leakage, workflow dead ends, UI overflow, flaky external connectors, production-only side effects, or missing traceability.

5. Design verifier layers

   Map only the needed verifiers across project, feature, component, and task layers. Use `references/verifier-taxonomy.md` for verifier types and `references/split-repo-verifier-patterns.md` for workspace boundaries.

6. Integrate with SDD and TDD

   Use `references/sdd-integration.md` to place the verifier stage between Specs and Tasks. Define which verifiers inform failing tests, which become CI gates, and which remain review checklists.

7. Produce the artifact

   Output a Verifier Architecture Proposal or a repo-local Verifier Profile. Use the templates in `templates/` as a starting structure, adapting them to repo conventions.

## Output Shape

For architecture-only requests, produce:

- Current verification inventory
- Missing verification and risk map
- Project, feature, component, and task verifier layers
- Verifier type matrix with automation, CI, and manual-review suitability
- SDD integration plan
- TDD usage guidance
- Split-repo mapping when applicable
- Proposed repo-local artifact locations
- Non-goals and rollout plan

For a repo-local artifact, prefer `openspec/changes/<change>/verifier.md` when Spectra is the change SSOT. If the repo does not use Spectra, place the artifact near the existing design or decision docs and state why.

## Resources

- `references/verifier-taxonomy.md`: verifier categories, purpose, automation fit, CI fit, and manual review needs.
- `references/sdd-integration.md`: how to insert the verifier stage into Proposal -> Design -> Specs -> Tasks -> Implementation -> Review.
- `references/split-repo-verifier-patterns.md`: how to design verification across coordination repos and child implementation repos.
- `templates/verifier-profile.md`: main repo-local verifier profile template.
- `templates/verifier-inventory.md`: existing verification inventory template.
- `templates/task-verifier-mapping.md`: task-to-verifier traceability template.

## Stop Conditions

Stop and report instead of inventing a verifier standard when:

- The repo has no accessible rules, specs, tasks, test scripts, or CI definitions.
- The workspace boundary is unclear and applying a shared verifier would cross repo ownership.
- The user asked for architecture only and the next step would modify code, tests, hooks, or CI.
- A verifier would require real credentials, production data, or live external side effects without explicit approval.
