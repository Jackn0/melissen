#!/bin/sh
set -eu
cd "$(dirname "$0")"
compiler=${LEAN:-lean}
"$compiler" --version
echo 'lean Structure.lean'
rc=0
"$compiler" Structure.lean || rc=$?
echo "exit code $rc"
exit "$rc"
