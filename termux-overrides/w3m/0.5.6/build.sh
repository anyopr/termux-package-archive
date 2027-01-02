#!/bin/bash
set -e

OPENSSH_BUILD="$GITHUB_WORKSPACE/termux-packages/packages/openssh/build.sh"
FOOT_BUILD="$GITHUB_WORKSPACE/termux-packages/x11-packages/foot/build.sh"
W3M_BUILD="$GITHUB_WORKSPACE/termux-packages/packages/w3m/build.sh"

bash "$GITHUB_WORKSPACE/termux-overrides/xcb-proto/1.17.0/build.sh"

sed -i 's/^TERMUX_PKG_REVISION=.*/TERMUX_PKG_REVISION=5/' "$W3M_BUILD"
sed -i 's|^TERMUX_PKG_DEPENDS=.*|TERMUX_PKG_DEPENDS="libgc, ncurses, openssl3, zlib"|' "$W3M_BUILD"
sed -i '/termux_step_pre_configure() {/a\
\	CFLAGS="-I$TERMUX_PREFIX/include/openssl-3 $CFLAGS"\
\	LDFLAGS="-L$TERMUX_PREFIX/lib/openssl-3 $LDFLAGS"\
\	PKG_CONFIG_PATH="$TERMUX_PREFIX/lib/openssl-3/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"\
\	export PKG_CONFIG_PATH' "$W3M_BUILD"
grep -q '^TERMUX_PKG_REVISION=5$' "$W3M_BUILD"
grep -q 'TERMUX_PKG_DEPENDS="libgc, ncurses, openssl3, zlib"' "$W3M_BUILD"
grep -q 'CFLAGS="-I\$TERMUX_PREFIX/include/openssl-3 \$CFLAGS"' "$W3M_BUILD"
grep -q 'LDFLAGS="-L\$TERMUX_PREFIX/lib/openssl-3 \$LDFLAGS"' "$W3M_BUILD"
grep -q 'PKG_CONFIG_PATH="\$TERMUX_PREFIX/lib/openssl-3/pkgconfig${PKG_CONFIG_PATH:+:\$PKG_CONFIG_PATH}"' "$W3M_BUILD"

sed -i 's/^TERMUX_PKG_REVISION=.*/TERMUX_PKG_REVISION=11/' "$OPENSSH_BUILD"
sed -i 's|openssl\( (= [^)]*)\)\?, termux-auth|openssl (= 1:3.5.0), termux-auth|' "$OPENSSH_BUILD"
grep -q '^TERMUX_PKG_REVISION=11$' "$OPENSSH_BUILD"
grep -q 'openssl (= 1:3.5.0)' "$OPENSSH_BUILD"

sed -i \
  's/^TERMUX_PKG_SHA256=.*/TERMUX_PKG_SHA256=4296be402b5684d049534598e69db92b918f92beac9dab76b585207045f0b037/' \
  "$FOOT_BUILD"

grep -q '4296be402b5684d049534598e69db92b918f92beac9dab76b585207045f0b037' "$FOOT_BUILD"
