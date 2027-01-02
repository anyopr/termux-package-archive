#!/usr/bin/env bash
set -e

BUILD="$GITHUB_WORKSPACE/termux-packages/packages/xcb-proto/build.sh"

python3 - "$BUILD" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
lines = path.read_text().splitlines(keepends=True)
matches = [
    index
    for index, line in enumerate(lines)
    if line.strip().startswith("rm -r ")
    and "xcbgen/__pycache__" in line
]
if len(matches) != 1:
    raise SystemExit(
        f"Expected exactly one xcbgen cache cleanup line in {path}, found {len(matches)}"
    )

indent = lines[matches[0]][: len(lines[matches[0]]) - len(lines[matches[0]].lstrip())]
lines[matches[0]] = indent + 'rm -rf "$TERMUX_PREFIX"/lib/python*/site-packages/xcbgen/__pycache__\n'
path.write_text("".join(lines))
PY

grep -q 'rm -rf "$TERMUX_PREFIX"/lib/python\*/site-packages/xcbgen/__pycache__' "$BUILD"
