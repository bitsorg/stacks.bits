package: defaults-gcc16
version: v1
env:
  CXXSTD: '23'
  CXXFLAGS: "-fPIC -g -O2 -std=c++${CXXSTD:-23}"
overrides:
  GCC-Toolchain:
    source: https://gitlab.cern.ch/bits/gcc-toolchain
    # Placeholder: bits/gcc-toolchain has no GCC 16 tag yet; set the real one when it exists.
    tag: v16.1.0-bits1
append_arch: -gcc16
---
