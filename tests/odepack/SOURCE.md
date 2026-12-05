# ODEPACK (compile-only source set)

Origin: https://www.netlib.org/odepack/
Files: `opkdmain.f`, `opkda1.f`, `opkda2.f` (double-precision ODEPACK: LSODA,
LSOD, LSODI, LSOIBT and their support routines). The single-precision `opks*`
files are omitted; they exercise the same control flow.
License: public domain (Netlib distribution of U.S. Government work; see the
`opkd-sum` header on the Netlib page).

Coverage: Fortran 77 with `SAVE` blocks, multi-entry state machines, extensive
statement-function use and long fixed-form source files.

Gate: `zig build compile-suite -Dsuite=odepack`
Known failures are listed in `baseline.txt`; the gate fails if a case regresses
or if a baselined case starts passing (shrink the baseline when it does).