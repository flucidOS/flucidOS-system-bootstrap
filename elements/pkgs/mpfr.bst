kind: autotools
description: GNU MPFR multiple-precision floating-point library

sources:
- kind: gnu
  name: mpfr

depends:
- pkgs/gmp.bst

build-depends:
- tools/toolchain.bst
