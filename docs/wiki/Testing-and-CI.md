# Testing and CI

## Gate reference

| Command | What it validates |
| --- | --- |
| `zig build check` | Whole compiler compiles (fast regression) |
| `zig build test` | Zig unit tests |
| `zig build fuzz` | Parser/semantic fuzz corpus |
| `zig build golden` | Codegen golden IR |
| `zig build diagnostic-golden` | Frontend diagnostic golden files |
| `zig build cc-diagnostic-golden` | `cc` translation diagnostic golden files |
| `zig build errors-docs-check` | `docs/errors.md` matches the catalog |
| `zig build architecture-audit` | Module structure, sizes and boundaries |
| `zig build constraints-check` | Architectural constraints |
| `zig build constraints-duplicate-check` | Duplicate-code budget |
| `zig build tools-check` | All development tools compile |
| `zig build verify` | NIST F78 reference execution (388 cases) |
| `zig build gcc-dg-verify` | Whole GCC `gfortran.dg` suite: compile, link, execute, diagnostics |
| `zig build compile-suite -Dsuite=dftatom\|odepack\|arpack` | Vendored compile-only suites |
| `zig build blas-verify` / `lapack-verify` / `lapack-verify-strict` | Numerical library validation |

## The no-skip ledger

`zig build gcc-dg-verify` runs the entire `tests/gcc-tests/gfortran.dg` tree and **accounts for every
scanned source**. Nothing is silently dropped:

- a source that needs an unimplemented capability is counted in `not_supported`, tagged with the
  requirement (`openmp`, `openacc`, `coarray`, `cpp`, `dec`, `preprocess`, `assemble`,
  `target_specific`, `multi_source`, `auxiliary`);
- `dg-do run` / `dg-do link` cases are linked and executed, checking the exit status and any
  `dg-output` expectations;
- the report keeps a per-case record with category, stage, requirement and the first diagnostic.

Category meanings:

| Category | Meaning |
| --- | --- |
| `ok` | Passed |
| `wrong_reject` | Valid program rejected |
| `missed_reject` | Invalid program accepted (expected diagnostic missing) |
| `diag_mismatch` | Diagnostic emitted, but not the expected text/location |
| `not_supported` | Requires a capability that is not implemented yet |
| `backend_failure` | IR rejected by `zig cc`, link failure, or wrong run-time behaviour |
| `infra` | Runner/harness defect |

### Budget model

`devtools/gcc-dg-budget.json` records the accepted count per category. A category may shrink freely;
growing it fails the gate. Not passing is **not** an error - only regressions are. The counts are
therefore a ratchet: every fixed case permanently lowers the accepted budget.

The ledger is emitted with

```bash
zig build gcc-dg-verify -- --report artifacts/gcc-dg.json --report-summary artifacts/gcc-dg.md
```

## Automated CI

Two workflows run on GitHub Actions:

| Workflow | Trigger | Scope |
| --- | --- | --- |
| `Docs` | changes under `docs/**` or any `*.md` | Cheap checks only: public-doc link/encoding/private-path checks, wiki sidebar consistency, error-site build |
| `Ledger` | nightly, manual | Full `gfortran.dg` ledger, pass rate and Pages status update |
| `CI` | code changes on `master`/PRs, nightly, manual | Build, unit tests, fuzz, golden and diagnostic goldens, architecture audit, NIST, BLAS, LAPACK, per-suite status |

Documentation-only changes do **not** start the full suite: `ci.yml` ignores `docs/**` and `*.md`
paths, so editing the wiki or a page only runs the `Docs` job (a few seconds) instead of the whole
compiler matrix.

### Pass rate

The nightly `Ledger` workflow runs on `windows-latest` (so its numbers stay comparable with the recorded budget) and publishes the result to GitHub Pages:

| Endpoint | Content |
| --- | --- |
| `https://kilnexus.github.io/Col6Forge/` | Error code lookup |
| `https://kilnexus.github.io/Col6Forge/gcc-dg-status.json` | Full ledger summary: accounted/runnable/passed/failed, pass rate, coverage, per-category counts, missing-capability breakdown |
| `https://kilnexus.github.io/Col6Forge/gcc-dg-shields.json` | shields.io endpoint used by the badge |
| `https://kilnexus.github.io/Col6Forge/ci-suites.json` | Per-suite results for the latest non-PR run |
| `https://kilnexus.github.io/Col6Forge/ci-suites-shields.json` | shields.io endpoint for the suite badge |

Definitions:

- **pass rate** = `ok / (accounted - not_supported)` - how many of the cases the compiler claims to
  support actually pass;
- **coverage** = `(accounted - not_supported) / accounted` - how much of the suite is claimed;
- **skipped** is always `0`: every scanned source is accounted for.

The badge is live:

```markdown
[![gfortran.dg pass rate](https://img.shields.io/endpoint?url=https%3A%2F%2Fkilnexus.github.io%2FCol6Forge%2Fgcc-dg-shields.json)](https://kilnexus.github.io/Col6Forge/gcc-dg-status.json)
```
## Reference-comparison suites

`zig build verify` compiles and runs NIST F78 programs with both gfortran and Col6Forge and compares
exit codes and stdout. BLAS and LAPACK use the same idea, with a documented fallback policy for
not-yet-translatable sources (`lapack-verify-strict` fails on any fallback).

## Vendored compile-only suites

These suites are pinned upstream sources with recorded provenance and licenses
(`tests/<suite>/SOURCE.md`) and a baseline of known failures (`baseline.txt`). The runner fails when a
new file breaks, and also when a baselined file starts passing, so the baseline can only shrink.

| Suite | Origin | Focus |
| --- | --- | --- |
| `dftatom` | certik/dftatom (MIT) | F90/95 arrays, sections, derived types, formatted I/O |
| `odepack` | Netlib ODEPACK (public domain) | F77 state machines, SAVE blocks, fixed-form |
| `arpack` | arpack-ng (BSD-3) | F77 reverse communication, `DOUBLE COMPLEX`, sequence association |

## Recommended sequence before a commit

```bash
zig build check -j1
zig build test -j1
zig build fuzz -j1
zig build golden -j1
zig build diagnostic-golden -j1
zig build cc-diagnostic-golden -j1
zig build architecture-audit -j1
zig build constraints-duplicate-check -j1
zig build errors-docs-check -j1
zig build verify -j1
zig build gcc-dg-verify -j1
```

Run builds with `-j1`: the compiler build is intentionally serialized to keep diagnostics and
artifacts deterministic.
