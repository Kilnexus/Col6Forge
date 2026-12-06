# Contributing

## Ground rules

- **Zig 0.17.1**, run from the repository root, builds serialized with `-j1`.
- Changes must keep every gate green (see [Testing and CI](Testing-and-CI)) and must not grow any
  budget in `devtools/gcc-dg-budget.json` or the duplicate-code budget.
- **No test-name or matcher special cases in the compiler.** Behaviour is fixed generally; tests only
  observe it.
- **Diagnostics stay single-source**: add codes to `src/common/error_catalog.zig` and regenerate
  `docs/errors.md`.
- **Local-only paths are never committed.** The repository keeps a small set of untracked, local
  development paths; they must not appear in tracked files, `.gitignore` entries, or documentation.

## Commit style

```
<type>(<scope>): <imperative summary>

- what changed and why
- behaviour before/after, measured numbers if the change moves the ledger
```

Useful types: `feat`, `fix`, `perf`, `test`, `docs`, `refactor`, `build`. Keep the subject short and
put the measured effect (for example `ok 3714 -> 3720, no regressions`) in the body; those numbers come
from the full ledger with `--dg-do-run`, the only pass-rate definition the project reports.

## Adding a test

- **Frontend/semantic diagnostic**: add a golden pair under `tests/diagnostic_golden/` (source plus
  `.diag`) and run `zig build diagnostic-golden -j1`.
- **Code generation**: add an IR golden under the golden corpus and run `zig build golden -j1`.
- **End-to-end**: if a GCC `gfortran.dg` case starts passing, lower the corresponding budget; if you
  add cases that need a missing capability, they are tracked automatically as `not_supported` with the
  requirement tag.
- **Vendored suite**: extend `tests/<suite>/baseline.txt` only downward; a baselined case that starts
  passing must be removed from the baseline in the same change.

## Review checklist

1. Does the change alter language behaviour? If yes, which ledger category moves?
2. Are diagnostics catalogued, positioned and golden-tested?
3. Did any budget grow? (must not)
4. Do `check`, `test`, `architecture-audit`, `constraints-*`, `errors-docs-check`, `verify` and
   `gcc-dg-verify` pass?
5. Is the change free of local-only paths and machine-specific assumptions?
