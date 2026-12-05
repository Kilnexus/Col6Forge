# Architecture

## Source layout

| Path | Purpose |
| --- | --- |
| `src/main.zig` | CLI entry point for IR mode and `cc` driver mode |
| `src/root.zig` | Exported library API (frontend, semantics, codegen, pipeline) |
| `src/frontend/` | Fixed/free-form normalization, lexer, parser |
| `src/semantic/` | Symbols and scopes, specification resolution, statement constraints, constant evaluation |
| `src/codegen/` | LLVM IR generation (expressions, statements, I/O, intrinsics, storage layout) |
| `src/runtime/` | `col6forge_rt`, the Fortran runtime linked by the driver |
| `src/driver/` | Pipeline orchestration and the `cc`-style driver |
| `src/tools/` | Golden/verify/gcc-dg/BLAS/LAPACK/perf/docgen/audit runners |
| `tests/` | Test assets: NIST F78, GCC `gfortran.dg`, BLAS, LAPACK, MINPACK, golden files, vendored suites |
| `docs/` | Public documentation, including the generated error catalog `docs/errors.md` |

## Pipeline stages

1. **Read** the source and detect fixed vs free form (extension + content heuristics).
2. **Normalize** logical lines (continuations, tabs, fixed-form columns) while keeping a map back to
   the original source positions, so diagnostics point at real lines and columns.
3. **Parse** into an AST; statement-level recovery keeps later diagnostics meaningful.
4. **Analyze** semantics: declarations, derived types, generics, procedure interfaces, constant
   expressions, statement functions, I/O control lists, intrinsic constraints.
5. **Generate LLVM IR** for the whole program unit (modules become prelude declarations; module
   interfaces between separate compilations travel as `.c6mod` files).
6. **Driver**: in `cc` mode the IR plus `col6forge_rt` is handed to `zig cc` for object or executable
   generation; target flags are forwarded.

Each stage has an explicit profile sampling point (`read`, `normalize`, `parse`, `semantic`,
`codegen`, `pipeline`), surfaced by `-ftime-report`.

## Design invariants

- **Diagnostics have a single source of truth**: `src/common/error_catalog.zig` defines every
  `CFxxxx` code, message and documentation anchor; `docs/errors.md` is generated from it and checked
  by `zig build errors-docs-check`.
- **No silent miscompilation**: constructs that are parsed but cannot be lowered (for example
  `SELECT TYPE`/`SELECT RANK`) fail with an explicit diagnostic instead of dropping code.
- **No test-name or matcher special-casing** in the compiler: tests exercise behaviour, the compiler
  never branches on a test's file name.
- **Architecture contracts are executable**: `zig build architecture-audit`,
  `constraints-check`, `constraints-duplicate-check` and line/size budgets fail the build when a
  module grows past its documented shape.

## Runtime

`src/runtime/col6forge_rt` implements formatted I/O (including dynamic formats), list-directed I/O,
unformatted/direct/stream I/O, `PAUSE`, numeric helpers and the pieces the driver needs. The driver
builds a per-target runtime object cache under `zig-cache/cc-driver/cache/`.

## Where to start reading

- Pipeline: `src/driver/pipeline/`
- Diagnostics: `src/common/error_catalog.zig`, `src/semantic/diagnostic.zig`
- Expression/codegen flow: `src/codegen/llvm/codegen/expression/dispatch/core.zig`
- I/O lowering: `src/codegen/llvm/stmts/io/`
- Intrinsics: `src/semantic/intrinsic_signature.zig` and `src/codegen/llvm/codegen/expression/intrinsics/`
