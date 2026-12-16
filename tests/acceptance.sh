#!/bin/sh
# End-to-end acceptance: bootstrap, configure, build and run ChkTeX's own
# `make check` against Test.tex, in a scratch copy of the tracked sources so the
# checkout stays clean. Requires autoconf, automake, a C compiler and make.
set -eu

repo=$(git rev-parse --show-toplevel)
work=$(mktemp -d "${TMPDIR:-/tmp}/chktex-acceptance.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM

cd "$repo"
git ls-files -z | xargs -0 cp --parents -t "$work"
cd "$work"

sh ./autogen.sh
./configure
make
make check

echo "ChkTeX acceptance passed: bootstrap, configure, build and make check."
