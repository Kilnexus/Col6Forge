# Getting Started

## Requirements

- **Zig 0.16.0 or newer.** `build.zig.zon` pins `minimum_zig_version = 0.16.0`.
- A repo-local pinned compiler ships with the checkout (`toolchain/zig/0.16.0`, untracked, ~345 MB).
  Restore it after a fresh clone with `scripts/bootstrap-toolchain.ps1`.
- Run every command from the repository root.
- `gfortran` is only needed for the reference-comparison suites (NIST F78, BLAS, LAPACK).
  Normal compilation and the Zig unit tests do not need it.

On Windows, put the pinned compiler first on `PATH` so another Zig installation cannot interfere:

```powershell
$env:PATH = "$PWD\toolchain\zig\0.16.0;$env:PATH"
zig build check -j1
```


## Build

```bash
zig build            # install zig-out/bin/col6forge, col6forge-cc and the runtime library
zig build check      # compile everything, do not run tests
zig build test       # run the Zig unit tests
```

## Compile a program

`hello.f` in the repository root:

```fortran
      PROGRAM HELLO
      WRITE (*,*) 'HELLO, COL6FORGE'
      END
```

Emit LLVM IR (IR mode does not create parent directories for `-o`):

```bash
zig build run -- hello.f -emit-llvm -o hello.ll
```

Build and run an executable (the runtime is linked automatically):

```bash
zig build cc -- hello.f -o zig-out/hello.exe
zig-out/hello.exe
# HELLO, COL6FORGE
```

## Command reference

### `col6forge` (IR mode)

| Flag | Meaning |
| --- | --- |
| `-emit-llvm` | Emit LLVM IR (default and only public output kind) |
| `-o <path>` | Output path; the parent directory must exist |
| `-fbounds-check` | Enable run-time array bounds checking |
| `-fpause-mode <auto\|continue\|stop>` | Strategy for `PAUSE` |
| `-ftime-report` / `--time-report` | Report read/normalize/parse/sema/codegen timings |
| `-h` / `--help` | Help |

### `col6forge cc` / `col6forge-cc` (driver mode)

```bash
zig build cc -- <inputs...> [options] [-- <zig-cc-flags...>]
```

Rules of thumb:

- Fortran sources go through the Col6Forge pipeline; other inputs are forwarded to `zig cc`.
- Unknown `-flag` options are forwarded to `zig cc`; use `-- <flags...>` for explicit forwarding.
- Without `-c`, `col6forge_rt` is linked whenever a Fortran input is present.
- `-c` with `-o` requires exactly one compilable input and accepts no pure linker inputs.
- `-target` / `--target`, `-mcpu` and `-ofmt` are honoured; runtime objects are cached per target.

```bash
zig build cc -- a.f b.f90 helper.c -O2 -o zig-out/app.exe
zig build cc -- a.f -c
zig build cc -- a.f -- -target x86_64-windows-gnu
```

Recognized Fortran extensions: `.f .for .f77 .f90 .f95 .f03`.
Recognized compilable non-Fortran inputs: `.c .cc .cpp .cxx .m .mm .s .S .ll`; anything else is
passed through as a linker input.

## Next

- [Language Support](Language-Support) - what compiles today
- [Testing and CI](Testing-and-CI) - how to validate a change
