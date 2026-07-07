# Verifier Taxonomy

Use this reference to select verifier types by risk. Do not apply every verifier by default.

| Verifier | Purpose | Good Fit | AI Automated | CI Fit | Human Review |
| --- | --- | --- | --- | --- | --- |
| Compile / Type | Catch syntax, type, and build-contract errors early. | TypeScript, Python typing, Rust, generated clients. | Yes | Yes | Usually no |
| Lint / Format | Enforce local code style and simple correctness rules. | Shared codebases, generated diffs, import boundaries. | Yes | Yes | Usually no |
| Unit Test | Prove local behavior at function, class, or composable level. | Pure logic, state transitions, data transforms. | Yes | Yes | Sometimes |
| Integration Test | Prove collaboration between modules, DB, queue, filesystem, or API. | Repositories, services, workflow engines, adapters. | Yes | Yes, if stable | Sometimes |
| Browser / E2E Smoke | Prove visible user flows in a real browser. | Routing, forms, auth, onboarding, critical user journeys. | Yes | Yes, focused only | Yes for UX-sensitive work |
| Schema / Contract | Prove data shape compatibility. | JSON Schema, OpenAPI, Prisma, generated types, event payloads. | Yes | Yes | Sometimes |
| Business Rule | Prove domain invariants. | Booking rules, dispatch rules, billing rules, eligibility rules. | Yes, with examples | Yes | Yes for ambiguous policy |
| Workflow / State Machine | Prove allowed transitions and blocked invalid paths. | Queues, watchers, approvals, lifecycle workflows. | Yes | Yes | Yes |
| Architecture | Prove dependency, layering, ownership, and SSOT rules. | Split repos, modular backends, plugin boundaries. | Partly | Partly | Yes |
| Security | Prove trust-boundary and exploitability controls. | Auth, permissions, sessions, tokens, PII, uploads, webhooks. | Partly | Partly | Yes |
| Performance | Prove latency, throughput, memory, or query constraints. | Large lists, exports, graph layouts, background jobs. | Partly | Sometimes | Yes |
| LLM Reviewer | Review behavior that deterministic tests cannot fully prove. | Summaries, generated copy, routing judgment, extraction quality. | Partly | No, unless bounded | Yes |
| Manual Reviewer | Capture judgment that should not be automated. | Product acceptance, policy interpretation, UX quality, rollout readiness. | No | No | Yes |
| Regression | Re-run known failure cases. | Fixed bugs, fragile integrations, edge-case workflows. | Yes | Yes | Sometimes |
| Acceptance | Show the change meets the user-facing outcome. | End-of-change review and release readiness. | Partly | Partly | Yes |

## Selection Heuristics

- Prefer deterministic verifiers for logic, schema, and workflow rules.
- Prefer browser verifiers only for user-visible behavior, not pure logic.
- Prefer manual review for product judgment, policy ambiguity, and UX quality.
- Prefer security verifiers when the change touches auth, permissions, tokens, secrets, file upload, PII, external URLs, payments, webhooks, SSRF-relevant fetches, or multi-tenant boundaries.
- Prefer architecture verifiers when the failure mode is dependency drift, repo-boundary confusion, generated-source misuse, or SSOT violation.
