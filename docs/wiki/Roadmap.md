# Roadmap

The roadmap is driven by the no-skip ledger: every scanned GCC `gfortran.dg` source appears in the
report, so each gap has a number attached to it. Improving the compiler means moving cases from a
failure/unsupported category into `ok`, and then lowering
`devtools/gcc-dg-budget.json` so the gain is locked in.

## Current ledger

| Category | Count | Nature |
| --- | ---: | --- |
| `ok` | 3712 | Passing |
| `not_supported` | 1743 | Needs an unimplemented capability |
| `wrong_reject` | 1345 | Valid code rejected |
| `missed_reject` | 383 | Invalid code accepted |
| `diag_mismatch` | 120 | Wrong diagnostic text/location |
| `backend_failure` | 1226 | IR/link failure or wrong run-time behaviour |

`not_supported` breakdown (main items): auxiliary/include fragments 663, OpenMP 159, coarray,
`-cpp` sources, DEC extensions, `dg-do preprocess`/`assemble`, target-specific predicates,
multi-source tests.

## Near-term work, highest impact first

1. **Runtime symbols and run-time correctness** (`backend_failure`, ~1226).
   Missing runtime entry points (`move_alloc`, abort helpers, I/O support) and run-time behaviour
   mismatches are the largest single block, and they are exactly the "compiles but is wrong" class
   that only end-to-end execution can find.
2. **`-cpp` preprocessing** (`not_supported`: cpp + part of auxiliary).
   A Fortran-aware preprocessor (`#include`, `#define`, `#ifdef`/`#if`, continuations) unlocks real
   HPC code bases and the vendored modern suites.
3. **Multi-source orchestration** (`dg-additional-sources`).
   Compile several sources together and resolve module interfaces between them.
4. **Target predicate evaluation**.
   Evaluate DejaGNU predicates for the host triple; keep only genuinely inapplicable cases in
   `target_specific`.
5. **OpenMP / coarray clause semantics**.
   Start with directive and clause validation (turns `missed_reject` into `ok`), then lowering.
6. **`SELECT TYPE` / `SELECT RANK`** (`CF4138`/`CF4139`).
   Run-time type/rank descriptors and dispatch; a contained project with a clear test target.
7. **Diagnostic alignment** (`diag_mismatch`, 120).
   Cheap wins: wording, primary span, and note structure that match the reference test expectations.
8. **`REAL(10)` - 80-bit extended precision (x86 only).**
   LLVM already provides `x86_fp80` (and Flang models `REAL(KIND=10)` with it), so this is a
   front-end/lowering task rather than a toolchain dependency: map `KIND=10` in type resolution,
   lower arithmetic and constants to `x86_fp80` (APFloat `x87DoubleExtended`), implement the
   x86_64 (16/16) and i386 (12/4) layout rules, and add 80-bit formatted/list-directed I/O to the
   runtime. Limits to document for users: arithmetic exists only on x86, LLVM optimises `x86_fp80`
   conservatively, and MSVC's `long double` is 64-bit so the type must not cross an MSVC ABI
   boundary. It unlocks the `REAL(10)` and `-mlong-double-80` style cases in the ledger.
   `REAL(16)` (`fp128`) needs a binary128 software runtime and stays out of scope for now.

## Definition of progress

A change is progress only if, with no category growth:

- `ok` grows and a budget category shrinks, **or**
- `not_supported` shrinks because a capability became real (`ok` or an honest failure category), **or**
- a runner/harness defect that produced spurious results is fixed.

Every accepted change must keep `devtools/gcc-dg-budget.json` at or below its recorded values.
