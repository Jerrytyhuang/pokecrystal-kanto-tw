#!/bin/sh
# Build the test-only ROM (wild encounters disabled) in a scratch copy.
# The shipped patch is always made from the normal build in the repo root.
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
DEST=${KTW_TESTBUILD:-/workspace/ktw-testbuild}
rm -rf "$DEST" && mkdir -p "$DEST"
(cd "$ROOT" && tar cf - --exclude=./.git --exclude=./poc --exclude='*.o' --exclude='*.gbc' .) | (cd "$DEST" && tar xf -)
cd "$DEST" && make TW_TEST_NOWILD=1 pokecrystal.gbc >/dev/null 2>&1
echo "$DEST/pokecrystal.gbc"
