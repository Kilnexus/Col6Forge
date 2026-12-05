# ARPACK (compile-only source set)

Origin: https://github.com/opencollab/arpack-ng
Pinned commit: 535c16af2d3623fce0d8cf453a114420a17a722d
License: BSD-3-Clause (see `COPYING`)

`src/` holds the `SRC/*.f` routines plus the `debug.h` and `stat.h` headers they
pull in with Fortran `INCLUDE`. Single and double precision real/complex
variants are kept.

Coverage: Fortran 77 reverse communication (`*saupd`/`*seupd` style), `SAVE`
state carried across calls, `DOUBLE COMPLEX`, and sequence association through
array-element actual arguments.

Gate: `zig build compile-suite -Dsuite=arpack`
Known failures are listed in `baseline.txt`; the gate fails if a case regresses
or if a baselined case starts passing (shrink the baseline when it does).