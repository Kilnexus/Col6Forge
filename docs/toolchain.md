# Project-Local Zig Toolchain

Col6Forge pins its build compiler inside the checkout. Builds must produce the
same result whether or not `zig` exists on `PATH`, which Zig release a version
manager (zvm) has selected, or which Zig another project installed system-wide.

## Layout

```text
scripts/bootstrap-toolchain.ps1      restores / upgrades the local toolchain
toolchain/zig/<version>/              vendored distribution (untracked)
toolchain/zig/<version>/zig.exe
toolchain/zig/<version>/lib/
```

`toolchain/zig/` is intentionally **not tracked**. The distribution is about
345 MB and must never be committed; each checkout restores it locally.

## Usage

Put the vendored compiler first on `PATH`, then use plain `zig`:

```powershell
$env:PATH = "$PWD\toolchain\zig\0.17.1;$env:PATH"
zig build check -j1
zig build test
zig build gcc-dg-verify -j1
zig cc hello.f -o zig-out/hello.exe
```

With the vendored directory on `PATH`:

- plain `zig` subprocesses (the build runner, test harness, `col6forge cc`,
  BLAS/LAPACK/gcc-dg runners) resolve to the pinned compiler;
- the compiler driver and runners consult `ZIG_EXE` / `COL6FORGE_ZIG_EXE` /
  `ZIG_LIB_DIR` before scanning `PATH`, so a local launcher can pin them
  explicitly;
- Zig's caches default to the user cache. Set `ZIG_LOCAL_CACHE_DIR` and
  `ZIG_GLOBAL_CACHE_DIR` to `.zig-cache` and `.zig-global-cache` inside the
  checkout to keep other Zig versions from poisoning the caches and to make
  `git clean`-style cleanup predictable.

Local development setups may wrap these steps in an untracked launcher; such
launchers are intentionally not part of this repository.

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
powershell -NoProfile -File scripts\bootstrap-toolchain.ps1 -Source 'D:\zig\0.17.1' -Force
```

To move to a new Zig release:

1. update `minimum_zig_version` in `build.zig.zon`;
2. run the bootstrap script with a matching `-Version`;
3. point your `PATH` (or local launcher) at the new version;
4. run the full regression matrix.

## Non-Windows and CI

The vendored binary is Windows-only. CI installs its own Zig release per
workflow and never sees this directory, because it is untracked. On Linux or
macOS, keep using the system `zig` with the version required by
`build.zig.zon`.
