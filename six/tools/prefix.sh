#!/usr/bin/env bash
# Optional extra theorem after an isolated verification, or verify.sh + UPSTREAM.
set -euo pipefail
cd "$(dirname "$0")/.."
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
if [[ -n "${UPSTREAM:-}" ]]; then
    unset LEAN_PATH
    LEAN_PATH="$(cd "$UPSTREAM/lean" && lake env printenv LEAN_PATH)"
fi
: "${LEAN_PATH:?Supply UPSTREAM or the Mathlib LEAN_PATH from the isolated build}"
work=$(mktemp -d "$PWD/.build/prefix-XXXXXXXX")
mkdir -p "$work/Witness"
if [[ -n "${ISOLATED_DIR:-}" ]]; then
    core="$ISOLATED_DIR"
elif [[ -f logs/isolated.log ]] && grep -q 'PASS isolated verification' logs/isolated.log && test -s "$(awk '/^Isolated build /{print $3}' logs/isolated.log)/Independent/Positive.olean"; then
    core=$(awk '/^Isolated build /{print $3}' logs/isolated.log)
else
    core=$(awk '/^fresh output /{print $3}' logs/clean.log)
fi
test -s "$core/Six/Result.olean"
core="$(cd "$core" && pwd)"
export LEAN_PATH="$work:$core:$LEAN_PATH"
if [[ ! -f "$core/Independent/Positive.olean" ]]; then
    mkdir -p "$work/Independent"
    for m in Statement Review Positive;do
        lean -o "$work/Independent/$m.olean" "Independent/$m.lean"
    done
fi
lean -o "$work/Witness/Prefix.olean" Witness/Prefix.lean
lean tests/PrefixAudit.lean >logs/prefix-axioms.log 2>&1 || { tail -20 logs/prefix-axioms.log;exit 1; }
python3 -B - <<'PY'
from pathlib import Path
import re
t=Path("logs/prefix-axioms.log").read_text()
seen=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]|'([^']+)' does not depend on any axioms",t)
names=[s.split()[-1] for s in Path("tests/PrefixAudit.lean").read_text().splitlines() if s.startswith("#print axioms ")]
if len(seen)!=len(names) or {a or c for a,b,c in seen}!=set(names):raise ValueError(seen)
for a,b,c in seen:
    if b and not {v.strip() for v in b.split(',')} <= {'propext','Classical.choice','Quot.sound'}:raise ValueError((a,b))
print('PASS',len(seen),'prefix theorem axiom queries')
PY
leanchecker -v Witness 2>&1 | tee logs/prefix-replay.log
grep -Fxq 'replaying Witness.Prefix' logs/prefix-replay.log
echo 'PASS prefix criterion'
