# Contributing

Verifier Architecture is intentionally small. Contributions should improve the reusable skill contract, references, templates, or installer without turning the repo into a project-specific workflow.

## Guidelines

- Keep `skills/verifier-architecture/SKILL.md` concise and action-oriented.
- Put reusable concepts in `references/`.
- Put copyable output structures in `templates/`.
- Avoid adding private project names, credentials, production URLs, or organization-specific policy as defaults.
- Update `README.md` when installation, usage, layout, or public behavior changes.
- Update `CHANGELOG.md` for user-visible changes.

## Before Publishing

Run:

```sh
sh -n scripts/install.sh
```

For a full smoke check, install from the GitHub repo into a temporary `CODEX_HOME` and confirm `skills/verifier-architecture/SKILL.md` exists.
