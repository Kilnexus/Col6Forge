# Module Interfaces (`.c6mod`) and Multi-File Builds

Col6Forge compiles one program unit at a time, so modules are shared between separate
compilations through a small interface file per module, `defs.c6mod`, written by the producer and
read by consumers.

## Producing interfaces

```bash
col6forge-cc provider.f90 -c -J build/modules -o build/provider.o
```

- `-J <dir>`: directory that receives one `<module>.c6mod` per module defined in the source.
- `-c`: compile only; this is the mode that emits interface files.

## Consuming interfaces

```bash
col6forge-cc consumer.f90 -c -I build/modules -o build/consumer.o
col6forge-cc build/provider.o build/consumer.o -o build/app
```

- `-I <dir>`: directory searched for `.c6mod` files.
- A consumer compiles against the recorded interface (types, generics, procedures) without
  re-parsing the producer.

## One-invocation builds

`zig build cc -- a.f90 b.f90` also works: the driver orders Fortran inputs by their module
dependencies, compiles each unit, and links the result. This is convenient for small projects; use
explicit `-J`/`-I` for incremental builds and build systems.

## Practical notes

- Interface files are an implementation detail; keep them in a build directory, not in the source
  tree.
- Changing a module's public surface requires recompiling its consumers; a build system should treat
  `.c6mod` files as dependencies.
- Runtime objects are cached per target under `zig-cache/cc-driver/cache/`; `-target`, `-mcpu` and
  `-ofmt` are honoured.
- Limitations: not every module feature is represented in the interface yet (see
  [Language Support](Language-Support)).
