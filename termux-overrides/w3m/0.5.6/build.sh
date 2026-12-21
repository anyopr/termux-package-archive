#!/bin/bash
set -e

OPENSSH_BUILD="$GITHUB_WORKSPACE/termux-packages/packages/openssh/build.sh"
FOOT_BUILD="$GITHUB_WORKSPACE/termux-packages/x11-packages/foot/build.sh"

sed -i 's/^TERMUX_PKG_REVISION=7$/TERMUX_PKG_REVISION=11/' "$OPENSSH_BUILD"
sed -i 's|, openssl, termux-auth|, openssl (= 1:3.5.0), termux-auth|' "$OPENSSH_BUILD"
grep -q '^TERMUX_PKG_REVISION=11$' "$OPENSSH_BUILD"
grep -q 'openssl (= 1:3.5.0)' "$OPENSSH_BUILD"

sed -i \
  's/1c9f09c119c5b24bd1934ce515e70f402b7d1b2c55f8218a16eddaa26e3f6fb0/2ac8ac8fb7646ac8d370dfc26bda2831ee951b4608d8783e9ec385a1b0ca3ff0/' \
  "$FOOT_BUILD"

grep -q '2ac8ac8fb7646ac8d370dfc26bda2831ee951b4608d8783e9ec385a1b0ca3ff0' "$FOOT_BUILD"
