# Col6Forge

**A Fortran frontend and compiler driver written in Zig.** It reads `.f/.for/.f77/.f90/.f95/.f03`
sources, runs its own lexical, parsing and semantic pipeline, emits LLVM IR, and hands that IR to
`zig cc` for object/executable generation. It is a standalone frontend, not a wrapper around
gfortran.

[![CI](https://github.com/Kilnexus/Col6Forge/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/Kilnexus/Col6Forge/actions/workflows/ci.yml)
[![Docs](https://github.com/Kilnexus/Col6Forge/actions/workflows/docs.yml/badge.svg?branch=master)](https://github.com/Kilnexus/Col6Forge/actions/workflows/docs.yml)
[![gfortran.dg pass rate](https://img.shields.io/endpoint?url=https%3A%2F%2Fkilnexus.github.io%2FCol6Forge%2Fgcc-dg-shields.json)](https://kilnexus.github.io/Col6Forge/gcc-dg-status.json)
[![CI suites](https://img.shields.io/endpoint?url=https%3A%2F%2Fkilnexus.github.io%2FCol6Forge%2Fci-suites-shields.json)](https://kilnexus.github.io/Col6Forge/ci-suites.json)
## Pipeline at a glance

```text
Fortran source
   -> fixed/free-form normalization (source-location preserving)
   -> lexer -> parser -> semantic analysis (symbols, scopes, constraints, diagnostics)
   -> LLVM IR
   -> zig cc (+ col6forge_rt runtime) -> object / executable
```

Two entry points:

| Entry point | Purpose |
| --- | --- |
| `col6forge` | Run the frontend and write LLVM IR (`-emit-llvm -o out.ll`) |
| `col6forge cc` / `col6forge-cc` | cc-like driver: Fortran inputs are translated, everything else is forwarded to `zig cc`, and the runtime is linked automatically |

## Status snapshot

The compiler is validated by a **no-skip** ledger over the whole GCC `gfortran.dg` tree: every
scanned source is accounted for, including sources that need capabilities that are not implemented
yet. See [Testing and CI](Testing-and-CI) for the current numbers and [Roadmap](Roadmap) for what is
left.

| Area | State |
| --- | --- |
| F77 core (fixed form, COMMON, ENTRY, alternate returns) | Stable |
| F90 arrays, constructors, modules, internal procedures | Stable |
| F2003 OOP basics (derived types, EXTENDS, type-bound procedures) | Implemented with limitations |
| `SELECT TYPE` / `SELECT RANK` | Parsed and checked; lowering requires run-time dispatch (explicit diagnostic, never silent miscompilation) |
| Coarrays, OpenMP, OpenACC, `-cpp` preprocessing | Not implemented yet; tracked as `not_supported` in the ledger |

## Quick links

- **Error code lookup**: <https://kilnexus.github.io/Col6Forge/> (searchable CFxxxx reference with real examples)
- [Getting Started](Getting-Started) - build the compiler and compile `hello.f`
- [Architecture](Architecture) - source layout and pipeline stages
- [Language Support](Language-Support) - supported, limited, rejected, missing
- [Testing and CI](Testing-and-CI) - the test tiers and the no-skip ledger
- [Diagnostics](Diagnostics) - `CFxxxx` error catalog and how to add one
- [Roadmap](Roadmap) - current gaps, ordered by impact
- [Contributing](Contributing) - conventions and the gate list

## License

Apache-2.0. See the `LICENSE` file in the repository.
