---
name: guard-col6forge-code-health
description: Project-specific maintenance and regression-prevention workflow for Col6Forge. Use whenever Codex audits, cleans, refactors, fixes, or optimizes this repository; changes diagnostics, error handling, compiler runners, test infrastructure, LLVM golden files, large Zig modules, duplicate baselines, performance-sensitive paths, GNU compatibility, ownership, OOM behavior, architecture contracts, or repository hygiene.
---

# Guard Col6Forge Code Health

Fix shared model boundaries once and preserve the repository's executable contracts. Prefer deletion, direct ownership, and focused sibling modules over compatibility layers or new abstractions.

## Load current context

1. Read `selfwiki/README.md` completely.
2. Read the task-relevant pages under `selfwiki/architecture/` and `selfwiki/development/`.
3. Read `docs/constraints.md` for the relevant Project Contract; inspect its code registry only when implementation detail is needed.
4. Treat `selfwiki/archive/` only as historical evidence, never current truth.
5. For documentation or Skill work, also use `manage-col6forge-project-context`.

## Workflow

1. Inspect the real flow and every caller of the shared function being changed. Use CodeGraph for indexed languages and `rg` only when Zig is absent from the index or the query is literal.
2. Identify the smallest ownership or model boundary that fixes all sibling callers.
3. Preserve unrelated changes in the dirty worktree.
4. Add the smallest regression check that fails without the fix. Use allocation-failure coverage for authoritative ownership/OOM paths.
5. Run proportional validation from `selfwiki/development/validation.md`; serialize Zig builds with `-j1`.
6. Remove task-created probes, worktrees, logs, caches, and generated debris when authorized.
7. Update `selfwiki/` after meaningful architecture, API, dependency, workflow, contract, or gate changes.
8. Run the SelfWiki guard so `selfwiki/` remains untracked, unignored, unstaged, and uncommitted.

## Hard invariants

- Keep explicit `Diagnostic Bag` data as the only production diagnostic truth source.
- Propagate allocation failure for authoritative data; best-effort failure is only for cleanup, replaceable caches, or secondary presentation.
- Give every runner-owned allocation one visible owner and one destruction path across success, mismatch, skip, timeout, OOM, and early error.
- Treat 900 lines as the extraction trigger for modified Zig files and 1000 lines as the executable hard limit.
- Preserve LLVM golden semantic sensitivity; never normalize external identities, module-global symbols, or string contents.
- Never increase duplicate baselines merely to pass a gate.
- Distinguish compiler compatibility failures from runner, harness, cache, and ownership failures.
- Never introduce file-name, GCC-case, or diagnostic-matcher production special cases to manufacture compatibility.

## Stop and redesign

Stop before proceeding if a change introduces a second diagnostic store, hides authoritative OOM, leaves runner ownership ambiguous, recreates a parallel semantic rule, adds a facade without separating responsibility, weakens a generated Contract, or turns archived documentation into a behavior source.

## Handoff

Report shared root causes, boundaries changed, exact gate results and counts, remaining compatibility gaps, temporary artifacts, and whether `selfwiki/` changed.
