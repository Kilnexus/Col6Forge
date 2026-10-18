---
name: manage-col6forge-project-context
description: Govern Col6Forge's project-local SelfWiki and Skill system. Use whenever Codex creates, audits, reorganizes, archives, or updates `selfwiki/`, `.agents/skills/`, project context, internal architecture notes, local baselines, or documentation deployment; also use when enforcing that `selfwiki/` remains untracked, unignored, unstaged, and uncommitted.
---

# Manage Col6Forge SelfWiki

Keep current project knowledge and historical evidence in one locally governed `selfwiki/` tree. Treat Git state as a hard invariant, not a documentation convention.

## Load context

1. Read `selfwiki/README.md` completely.
2. Read `references/selfwiki-system.md` completely before creating, reorganizing, migrating, archiving, or structurally auditing documentation.
3. Read `selfwiki/governance/documentation.md` for Col6Forge's current documentation deployment.
4. Read `selfwiki/governance/skills.md` and the active system Skill-creation guidance for any Skill change.
5. Read only the task-relevant current pages after that. Use `selfwiki/archive/` only as historical evidence, never current truth.

## Enforce the local-only root

- Never run `git add` on `selfwiki/`.
- Never add `selfwiki/` to `.gitignore`, `.git/info/exclude`, or a global ignore file.
- Never commit or intentionally track `selfwiki/`.
- Stop if `selfwiki/` is tracked, ignored, staged, missing, or outside the repository.
- Run `scripts/check-selfwiki.ps1` before and after changing local context.

Git has no pre-add hook. The SelfWiki check and pre-commit hook detect accidental staging and block submission; they do not make `git add` impossible.

## Update documentation

1. Run the full SelfWiki check before editing.
2. Apply the ownership and lifecycle rules in `references/selfwiki-system.md` to the smallest owning page.
3. Archive superseded evidence and replace current snapshots; do not create addenda or parallel truth.
4. Update page status, verification date, index, and links.
5. Run the full SelfWiki check.

## Update project Skills

1. Reuse the smallest existing Skill whose trigger owns the task; add a new Skill only for a distinct reusable capability.
2. Keep `SKILL.md` procedural. Move durable detail to a directly linked `references/` file and deterministic operations to `scripts/`.
3. Keep frontmatter to `name` and trigger-focused `description`; keep project facts and volatile results out of the Skill.
4. Regenerate `agents/openai.yaml` only when its UI metadata is stale.
5. Run the active system Skill creator's `quick_validate.py` for every changed Skill, then forward-test material workflow changes on a realistic task.

## Deploy local protection

Install or refresh the managed pre-commit hook:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/manage-col6forge-project-context/scripts/install-local-hook.ps1
```

The installer refuses to overwrite an unrelated existing hook.

## Validate

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/manage-col6forge-project-context/scripts/check-selfwiki.ps1
```

Report the Git invariant result, SelfWiki migrations, encoding/layout/link/index result, Skill validation, hook deployment, and forward-test result.
