# Language Support

This page is the human-readable counterpart of the ledger in
[Testing and CI](Testing-and-CI). It states what the compiler accepts confidently, what it accepts
with limitations, and what it deliberately rejects.

## Stable

- **F77 core**: fixed-form sources, `INTEGER`/`REAL`/`DOUBLE PRECISION`/`COMPLEX`/`LOGICAL`/
  `CHARACTER`, `COMMON`, `DATA`, `EQUIVALENCE`, `DO`/`IF`/`GOTO`, `SUBROUTINE`/`FUNCTION`, `ENTRY`,
  alternate returns, statement functions.
- **F90 arrays**: `ALLOCATABLE`, array constructors `[...]` and `(/.../)`, whole-array and section
  expressions, elemental intrinsics on arrays, `RESHAPE`, intrinsic reductions.
- **F90 modules**: `USE`/`ONLY`/rename, module procedures and generics, host association.
- **Internal procedures** and `CONTAINS`.
- **Formatted and list-directed I/O**, internal writes, dynamic (variable) formats.

## Implemented with explicit limitations

| Feature | Limitation |
| --- | --- |
| F2003 OOP basics (derived types, `EXTENDS`, type-bound procedures, `GENERIC`) | Inheritance and dispatch are static; no run-time polymorphism |
| `ASSOCIATE` | Selector is substituted into the body and re-evaluated per use; single evaluation is only guaranteed for variable/section selectors |
| `BIND(C)` / `iso_c_binding` | Parsed and checked; some symbol-generation paths remain incomplete |
| `SUBMODULE` | Recognized by the parser; code generation is incomplete |
| F90 modules across files | Works through `.c6mod` module interfaces and dependency-ordered multi-input `cc` builds; not every module feature is covered |

## Rejected with an explicit diagnostic

- **`SELECT TYPE`** (`CF4138`) and **`SELECT RANK`** (`CF4139`): parsed and type-checked, but their
  lowering needs run-time type/rank dispatch, which is not implemented. Programs fail loudly instead
  of silently losing the construct body.
- **Constructs that need unimplemented runtime support** are rejected at compile time rather than
  producing wrong code.

## Not supported yet

- **Coarrays** and `SYNC` statements (F2008 concurrency).
- **OpenMP** and **OpenACC** directives (parsed as comments/ignored at present, tracked in the
  ledger as `not_supported`).
- **`-cpp` preprocessing** of `.F`/`.F90`/`.fpp` sources.
- **DEC extensions** (`-fdec`).
- Advanced F2003 procedure pointers and complex abstract interfaces in all positions.

Each missing capability is enumerated in the `not_supported` category of the ledger, broken down by
requirement (`openmp`, `openacc`, `coarray`, `cpp`, `dec`, `preprocess`, `assemble`,
`target_specific`, `multi_source`, `auxiliary`), so the gap is measurable rather than hidden.
