kind: stack
description: This is the bootstrap, configured to produce executables that link against toolchain's libraries

depends:
- pkgs/fs.bst
- tools/sysroot-setup.bst
- all.bst
