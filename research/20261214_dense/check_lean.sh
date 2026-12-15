#!/bin/sh
set -eu
cd "$(dirname "$0")"
compiler=${LEAN:-lean}
"$compiler" --version
for f in Margins.lean Tail.lean; do
    echo "lean $f"
    rc=0
    "$compiler" "$f" || rc=$?
    echo "exit code $rc"
    test "$rc" = 0
done
