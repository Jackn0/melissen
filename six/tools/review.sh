#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${LEAN_PATH:?use the Lake environment of the pinned upstream checkout}"
out="$(cd "$1" && pwd)"
test -s "$out/Six/Result.olean"
extra=$(mktemp -d "$PWD/.build/review-XXXXXXXX")
mkdir -p "$extra/Independent" logs
logdir="${REVIEW_LOG_DIR:-logs}"
mkdir -p "$logdir"
export LEAN_NUM_THREADS="${REPLAY_THREADS:-3}"
# Only mathlib and the original library are on the path for this statement.
lean -o "$extra/Independent/Statement.olean" Independent/Statement.lean
export LEAN_PATH="$extra:$out:$LEAN_PATH"
lean -o "$extra/Independent/Review.olean" Independent/Review.lean
lean -o "$extra/Independent/Positive.olean" Independent/Positive.lean
echo 'Indexed statement, equivalence, positivity and uniqueness of radii compiled'
lean tests/Negative.lean
echo 'Controls passed (4 true, 14 false)'
lean tests/inspect.lean >"$logdir/inspect.log" 2>&1 || { tail -24 "$logdir/inspect.log"; exit 1; }
grep -F 'inspection passed' "$logdir/inspect.log"
grep 'depends on axioms' "$logdir/inspect.log"
leanchecker -v Independent >"$logdir/indexed-replay.log" 2>&1 || { tail -24 "$logdir/indexed-replay.log"; exit 1; }
grep -Fx 'replaying Independent.Statement' "$logdir/indexed-replay.log"
grep -Fx 'replaying Independent.Review' "$logdir/indexed-replay.log"
grep -Fx 'replaying Independent.Positive' "$logdir/indexed-replay.log"
if [[ "${2:-0}" = 1 ]]; then
    echo 'Starting fresh replay of the indexed theorem with dependencies'
    leanchecker --fresh -v Independent.Positive >"$logdir/indexed-fresh.log" 2>&1 || { tail -24 "$logdir/indexed-fresh.log"; exit 1; }
    grep -Fx 'replaying Independent.Positive with --fresh' "$logdir/indexed-fresh.log"
    echo 'Fresh kernel replay passed' | tee -a "$logdir/indexed-fresh.log"
fi
echo 'PASS additional review'

