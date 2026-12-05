# hydrogen bundle

`hydrogen.f90` is the concatenation of these `../src` modules, in this order,
followed by upstream `dftatom/tests/hydrogen/hydrogen.f90`:

    types constants utils mesh ode1d energies rpoisson rschroed rdirac
    states mixings reigen dft_data dft drivers dftatom

Keep this order when regenerating the bundle: each module must appear after the
modules it `USE`s. The upstream dependency list lives in
`dftatom/src/Makefile.manual`.