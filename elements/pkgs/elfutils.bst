kind: autotools

sources:
- kind: git_tag
  url: sourceware:elfutils.git

depends:
- pkgs/glibc.bst
- pkgs/zlib.bst
- pkgs/flex.bst

build-depends:
- tools/toolchain.bst

environment:
  CFLAGS: >-
    -Wno-error=unused-but-set-variable
    -Wno-error=discarded-qualifiers
    -Wno-error=unterminated-string-initialization

variables:
  conf-local: >-
    --disable-debuginfod
    --disable-libdebuginfod
    --enable-maintainer-mode
