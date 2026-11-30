kind: autotools

sources:
- kind: git_tag
  url: sourceware:debugedit.git
  track: main

depends:
- pkgs/glibc.bst
- pkgs/elfutils.bst
- pkgs/cpio.bst
- pkgs/xz.bst
- pkgs/gdb.bst

runtime-depends:
- pkgs/dwz.bst

build-depends:
- freedesktop-sdk.bst:bootstrap/xxhash.bst
- pkgs/help2man.bst
- tools/toolchain.bst

environment:
  CPPFLAGS: -idirafter /usr/include
