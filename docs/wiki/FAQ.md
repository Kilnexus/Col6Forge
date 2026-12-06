# FAQ / Troubleshooting

## Which Zig version do I need?

`0.17.1` or newer (`build.zig.zon` declares `minimum_zig_version = 0.17.1`). On Windows the checkout
may ship a pinned compiler under `toolchain/zig/0.17.1`; put it first on `PATH`:

```powershell
$env:PATH = "$PWD\toolchain\zig\0.17.1;$env:PATH"
```

## Why do I have to build with `-j1`?

The compiler build and the test runners are intentionally serialized. Parallel jobs make diagnostics,
cache writes and performance timings nondeterministic; `-j1` keeps results reproducible.

## `error: FileNotFound` when compiling `.F`/`.F90` files

Preprocessed sources are not supported yet: they are reported as `not_supported` (`cpp` requirement)
in the ledger rather than being compiled. Use plain `.f90`/`.f` sources, or preprocess the file
yourself before the compiler sees it.

## `SELECT TYPE` / `SELECT RANK` fails with `CF4138` / `CF4139`

Those constructs require run-time type/rank dispatch, which is not implemented. The compiler rejects
them explicitly instead of silently dropping the block. Do not work around it by compiling with
another compiler silently; track the limitation in [Roadmap](Roadmap).

## A module compiles alone but not in a multi-file build

Check that the producer was compiled with `-J <dir>` and the consumer with `-I <same dir>`, and that
the consumer is recompiled when the producer's interface changes. See
[Module Interfaces](Module-Interfaces).

## Linker errors such as `undefined symbol: move_alloc_`

The program used a run-time entry point that `col6forge_rt` does not provide yet. These are visible
in the ledger as `backend_failure`; they are real gaps, not harness noise. If you hit one, prefer
reporting it with the smallest reproducer over adding a local workaround.

## `verify` needs `gfortran`

`zig build verify`, `blas-verify` and `lapack-verify` compare against a reference compiler and
therefore need `gfortran` on `PATH`. The remaining gates do not.

## How do I know a change did not regress anything?

Run the gate list in [Testing and CI](Testing-and-CI). The authoritative signal for language work is
the gcc-dg ledger: a change is good if no category grows and at least one shrinks, and the budget file
is lowered in the same commit.

## Where do I report a bug?

Open an issue on <https://github.com/Kilnexus/Col6Forge/issues> with:

1. the smallest Fortran source that reproduces it,
2. the exact command line,
3. the diagnostic code (`CFxxxx`) and the message,
4. for wrong-code bugs, the expected and actual program output.

## Does Col6Forge support `REAL(10)` / 80-bit `long double`?

Not yet. LLVM already has the necessary IR type (`x86_fp80`) and Flang models `REAL(KIND=10)` with
it, so this is a front-end and lowering task rather than a toolchain dependency: kind `10` is not
resolved, storage layout and arithmetic are not lowered, constants do not use the x87 extended
format, and the runtime has no 80-bit I/O path.

Because 80-bit extended arithmetic only exists on x86, the feature is planned for x86 targets only
(16-byte size/alignment on x86_64, 12/4 on i386). Two practical caveats: LLVM optimises `x86_fp80`
conservatively, and MSVC's `long double` is 64-bit, so values must not cross an MSVC ABI boundary.
See [Language Support](Language-Support) for the status table and implementation order.