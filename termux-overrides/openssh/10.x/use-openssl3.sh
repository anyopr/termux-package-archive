#!/usr/bin/env bash
set -euo pipefail

OPENSSH_BUILD="$GITHUB_WORKSPACE/termux-packages/packages/openssh/build.sh"

if grep -Eq '^TERMUX_PKG_DEPENDS=.*(^|, )openssl(,|")' "$OPENSSH_BUILD"; then
  sed -i -E '/^TERMUX_PKG_DEPENDS=/ s/(^|, )openssl(,|")/\1openssl3\2/' "$OPENSSH_BUILD"
elif ! grep -Eq '^TERMUX_PKG_DEPENDS=.*(^|, )openssl3(,|")' "$OPENSSH_BUILD"; then
  echo "Expected openssl dependency not found in $OPENSSH_BUILD" >&2
  exit 1
fi

grep '^TERMUX_PKG_DEPENDS=' "$OPENSSH_BUILD"
