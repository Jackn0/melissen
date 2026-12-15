#!/usr/bin/env bash
# Additional diagnostic for the full pinned upstream package, including modules
# that are not imported by Six.Result.
set -euo pipefail
cd "$(dirname "$0")/.."
: "${UPSTREAM:?point to the built malfatti checkout}"
unset LEAN_PATH LEAN_SRC_PATH
LEAN_PATH="$(cd "$UPSTREAM/lean" && lake env printenv LEAN_PATH)"
export LEAN_PATH LEAN_NUM_THREADS="${REPLAY_THREADS:-3}"
mkdir -p logs
leanchecker -v Definitions Modules Results >logs/replay-upstream.log 2>&1 || { tail -20 logs/replay-upstream.log; exit 1; }
python3 -B - <<'PY'
from pathlib import Path
import re
s=Path("logs/replay-upstream.log").read_text()
found=set(re.findall(r"^replaying (\S+)",s,re.M))
expected={p.removesuffix('.lean').replace('/','.') for p in re.findall(r"  lean/((?:Definitions|Modules|Results)[^ ]*?\.lean)\n",Path("upstream.sha256").read_text())}
if not expected or found!=expected:raise RuntimeError((len(expected),len(found),expected-found,found-expected))
print("PASS upstream kernel replay",len(expected),"modules")
PY
