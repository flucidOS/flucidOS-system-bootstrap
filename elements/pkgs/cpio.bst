kind: autotools

sources:
- kind: gnu
  name: cpio
- kind: patch
  path: patches/cpio/0001-fix-xstat-function-pointer-prototype.patch

build-depends:
- tools/toolchain.bst

variables:
  conf-local: --with-rmt=%{libexecdir}/rmt

# Will not build w/ GCC 10+ without -fcommon
environment:
  CFLAGS: -fcommon
