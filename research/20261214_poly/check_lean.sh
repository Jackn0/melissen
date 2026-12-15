#!/bin/sh
set -eu
cd "$(dirname "$0")"
TOOL=${LEAN:-lean}
"$TOOL" --version
echo 'lean Growth.lean'
rc=0
"$TOOL" Growth.lean || rc=$?
echo "exit code $rc"
exit "$rc"
