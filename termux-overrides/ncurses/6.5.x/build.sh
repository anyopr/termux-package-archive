#!/bin/bash
set -e

BUILD="$GITHUB_WORKSPACE/termux-packages/x11-packages/foot/build.sh"

grep -Eq 'TERMUX_PKG_VERSION=.*1\.23\.1' "$BUILD"
grep -Eq '^TERMUX_PKG_SRCURL=https://codeberg\.org/dnkl/foot/archive/\$\{TERMUX_PKG_VERSION\}\.tar\.gz$' "$BUILD"

sed -i \
  's/^TERMUX_PKG_SHA256=02072b8f0aaf26907b6b02293c875539ce52fc59079344e7cf811ab03394cfa3$/TERMUX_PKG_SHA256=b3fa774983abb5f95aecca4557d146091d8666bc65fb310d4d3e38327357ade9/' \
  "$BUILD"

grep -q 'b3fa774983abb5f95aecca4557d146091d8666bc65fb310d4d3e38327357ade9' "$BUILD"
