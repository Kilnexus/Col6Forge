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

## Floating-point kinds

| Fortran type | Format | Status |
| --- | --- | --- |
| `REAL(4)` / default `REAL` | IEEE 754 binary32 | Supported |
| `REAL(8)` / `DOUBLE PRECISION` | IEEE 754 binary64 | Supported |
| `REAL(10)` | x87 80-bit extended (15 exponent bits, 64-bit significand with an explicit integer bit) | Not implemented; planned for x86 targets |
| `REAL(16)` | IEEE 754 binary128 | Not implemented (needs `fp128` lowering and a soft-float runtime) |
| `COMPLEX(4)` / `COMPLEX(8)` | pairs of the supported real kinds | Supported |
| `COMPLEX(10)` / `COMPLEX(16)` | pairs of the 80-bit / 128-bit kinds | Not implemented |

### Why `REAL(10)` is x86-only

- **LLVM already has the type.** `x86_fp80` is an official LLVM IR floating-point type, and constant
  folding works through APFloat's `x87DoubleExtended` semantics. Flang models `REAL(KIND=10)` the
  same way, so nothing needs to be added to LLVM itself.
- **Arithmetic only exists on x86.** No other mainstream target has 80-bit extended hardware. On
  non-x86 targets the value can only be carried as an 80-bit integer plus soft-float helpers - this
  is exactly how Zig lowers its `f80` type (`x86_fp80` on x86, `u80` plus compiler-rt helpers
  elsewhere), and it is also why Col6Forge plans `REAL(10)` for x86 only.
- **Optimisation is conservative.** LLVM does not vectorise or aggressively propagate `x86_fp80`,
  so `REAL(10)` is a compatibility/precision feature rather than a fast path.
- **ABI details matter.** 16-byte size and alignment on x86_64; 12-byte size with 4-byte alignment
  on i386. On Windows, MSVC's `long double` is 64-bit, so `REAL(10)` must not cross an ABI boundary
  with MSVC-built libraries.

Implementing it requires, in order:

1. accept `KIND=10` in type resolution (kind selector, `selected_real_kind`, `storage_size`);
2. lower arithmetic, comparisons and constants to `x86_fp80` (APFloat `x87DoubleExtended`);
3. lay out storage, derived-type components and array elements per the ABI above;
4. runtime I/O for 80-bit values - formatted and list-directed reads/writes currently only have a
   `double` path.

`REAL(16)`/`COMPLEX(16)` additionally need `fp128` code generation and a binary128 software runtime;
they are out of scope for the near term.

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
- **`REAL(10)` / `REAL(16)`** and their complex forms (see [Floating-point kinds](#floating-point-kinds)
  for the exact status, platform constraints and implementation steps).
- Advanced F2003 procedure pointers and complex abstract interfaces in all positions.

Each missing capability is enumerated in the `not_supported` category of the ledger, broken down by
requirement (`openmp`, `openacc`, `coarray`, `cpp`, `dec`, `preprocess`, `assemble`,
`target_specific`, `multi_source`, `auxiliary`), so the gap is measurable rather than hidden.
