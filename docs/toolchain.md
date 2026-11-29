# Project-Local Zig Toolchain

Col6Forge pins its build compiler inside the checkout. Builds must produce the
same result whether or not `zig` exists on `PATH`, which Zig release a version
manager (zvm) has selected, or which Zig another project installed system-wide.

## Layout

```text
zig.cmd                              wrapper, the supported entry point on Windows
scripts/bootstrap-toolchain.ps1      restores / upgrades the local toolchain
toolchain/zig/<version>/              vendored distribution (gitignored)
toolchain/zig/<version>/zig.exe
toolchain/zig/<version>/lib/
```

`toolchain/zig/` is intentionally **not tracked**. The distribution is about
345 MB and must never be committed; each checkout restores it locally.

## Usage

```powershell
.\zig.cmd build check -j1
.\zig.cmd build test
.\zig.cmd build gcc-dg-verify -j1
.\zig.cmd cc -- hello.f -o zig-out/hello.exe
```

`zig.cmd` resolves the repository root from its own location, so it works from
any shell, drive or working directory. It then:

- puts `toolchain\zig\<version>` first on `PATH`, so plain `zig` subprocesses
  (the build runner, test harness, `col6forge cc`, BLAS/LAPACK/gcc-dg runners)
  resolve to the pinned compiler;
- exports `ZIG_EXE` / `COL6FORGE_ZIG_EXE` / `ZIG_LIB_DIR`, which the compiler
  driver and runners consult before scanning `PATH`;
- pins `ZIG_LOCAL_CACHE_DIR` and `ZIG_GLOBAL_CACHE_DIR` to `.zig-cache` and
  `.zig-global-cache` inside the checkout, so other Zig versions cannot poison
  the caches and `git clean`-style cleanup is predictable;
- returns the compiler's exit code unchanged.

The wrapper is a thin forwarder: any `zig` argument works, including
`version`, `env`, `fmt`, `build` and `cc`.

## Restore and Upgrade

If `toolchain/zig/` is missing (fresh clone, deleted cache, another machine):

```powershell
powershell -NoProfile -File scripts\bootstrap-toolchain.ps1
```

The script resolves a source distribution in this order and verifies it with
`zig version` before and after copying:

1. `-Source <dir>` if given; the directory must contain `zig.exe` and `lib\`.
2. `%USERPROFILE%\.zvm\<version>` (zvm layout).
3. The installation that currently provides `zig` on `PATH`.

```powershell
# explicit source, replace an existing copy
powershell -NoProfile -File scripts\bootstrap-toolchain.ps1 -Source 'D:\zig\0.16.0' -Force
```

To move to a new Zig release:

1. update `minimum_zig_version` in `build.zig.zon`;
2. run the bootstrap script with a matching `-Version`;
3. update the version in `zig.cmd`;
4. run the full regression matrix.

## Non-Windows and CI

The vendored binary is Windows-only. CI installs its own Zig release per
workflow and never sees this directory, because it is untracked. On Linux or
macOS, keep using the system `zig` with the version required by
`build.zig.zon`.
