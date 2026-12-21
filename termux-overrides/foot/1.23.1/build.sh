#!/bin/bash
set -e

BUILD="$GITHUB_WORKSPACE/termux-packages/x11-packages/foot/build.sh"

sed -i \
  's/02072b8f0aaf26907b6b02293c875539ce52fc59079344e7cf811ab03394cfa3/b3fa774983abb5f95aecca4557d146091d8666bc65fb310d4d3e38327357ade9/' \
  "$BUILD"

grep -q 'b3fa774983abb5f95aecca4557d146091d8666bc65fb310d4d3e38327357ade9' "$BUILD"
