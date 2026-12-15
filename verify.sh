#!/usr/bin/env bash
# Run from the assembled source tree. Never use the DSW build objects as input.
set -euo pipefail
cd "$(dirname "$0")"
export PACKAGE="$PWD" PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
export CACHE_DIR="${CACHE_DIR:-$HOME/.cache/melissen-lean-20261214}"
export BUILD_JOBS="${BUILD_JOBS:-${JOBS:-4}}"
export JOBS="${JOBS:-4}" MTHREAD="${MTHREAD:-2}" REPLAY_JOBS="${REPLAY_JOBS:-2}"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
mode=normal
flags=()
label=T.Ten
localonly=0
for arg in "$@";do
    case "$arg" in
      --local) localonly=1; flags+=(--local);;
      --records) mode=records;;
      --fresh) mode=fresh;flags+=(--fresh);;
      T.Seven|T.Eight|T.NineGlobal|T.Ten|T.FiniteValue) label="$arg";;
      *) echo 'Usage: bash verify.sh [--records | --local | --fresh] [T.Ten | T.NineGlobal | T.Eight | T.Seven | T.FiniteValue]' >&2;exit 2;;
    esac
done
tag=${label//./-}
python3 -B - "$tag" "$mode" <<'PY'
from pathlib import Path
import sys,hashlib
base=Path('six')
def check(root,manifest):
    for line in manifest.read_text().splitlines():
        h,name=line.split('  ',1)
        if hashlib.sha256((root/name).read_bytes()).hexdigest()!=h:
            raise SystemExit('File differs from six-circle snapshot: '+name)
check(base,base/'DELIVERY.sha256')
check(base,base/'sources.sha256')
check(base/'vendor/malfatti',base/'upstream.sha256')
print('Six-circle snapshot and fixed upstream hashes OK')
tag=sys.argv[1]
for t in [tag]+(['T-Seven'] if tag=='T-FiniteValue' and sys.argv[2]=='records' else []):
    size={'T-Ten':10,'T-NineGlobal':9,'T-Eight':8,'T-Seven':7}.get(t)
    for line in Path('logs',t+'.sha256').read_text().splitlines():
        f=Path(line.split('  ')[1])
        if not f.is_file():
            raise SystemExit(f'Missing {f}. '+(f'Run: python3 -B tools/restore.py {size}' if size else 'Check the Git checkout.'))
PY
if [[ $mode = records ]];then
    exec python3 -Bu tools/verify_records.py "$label"
fi
mkdir -p .verify "$CACHE_DIR"
run=$(mktemp -d "$PWD/.verify/new.XXXXXXXX")
echo "Clean directory $run"
six="$run/six"
cp -R "$PACKAGE/six" "$six"
if [[ $localonly = 1 ]];then
    UPSTREAM="${UPSTREAM:-$CACHE_DIR/malfatti}"
else
    UPSTREAM="${UPSTREAM:-$six/vendor/malfatti}"
fi
UPSTREAM="$(cd "$UPSTREAM" && pwd)"
export UPSTREAM
if [[ -d "$CACHE_DIR/lean-4.34.1-darwin_aarch64/bin" && "$(uname -ms)" = 'Darwin arm64' ]]; then
    export PATH="$CACHE_DIR/lean-4.34.1-darwin_aarch64/bin:$PATH"
fi
unset LEAN_PATH LEAN_SRC_PATH OUTDIR BUILDID SCAN_ONLY REVIEW_LOG_DIR
lean --version | grep -F 'version 4.34.1,'
if [ "${#flags[@]}" -eq 0 ];then bash "$six/verify.sh";else bash "$six/verify.sh" "${flags[@]}";fi
out=$(awk '/^fresh output /{print $3}' "$six/logs/clean.log"|tail -1)
test -s "$six/$out/Six/Result.olean"
# The independent question and bridge are built separately by six/tools/review.sh.
independent=("$six"/.build/review-*)
test "${#independent[@]}" = 1
test -s "${independent[0]}/Independent/Review.olean"
base_path=$(cd "$UPSTREAM/lean" && lake env printenv LEAN_PATH)
export LEAN_PATH="$run/.out:${independent[0]}:$six/$out:$base_path"
cd "$run"
mkdir -p .out tests logs
cp -R "$PACKAGE/tools" .
python3 -B - "$label" <<'PY'
import os,shutil,sys,hashlib
from pathlib import Path
d=Path(os.environ['PACKAGE'])
label=sys.argv[1].replace('.','-')
z=d/'logs'/(label+'.sha256')
if not z.is_file():raise SystemExit('Missing source manifest '+str(z))
for line in z.read_text().splitlines():
    digest,item=line.split('  ')
    path=Path(item)
    assert path.parts[0]=='T' and '..' not in path.parts and path.suffix=='.lean'
    src=d/path
    if hashlib.sha256(src.read_bytes()).hexdigest()!=digest:raise ValueError(str(src))
    path.parent.mkdir(exist_ok=True,parents=True)
    try:os.link(src,path)
    except OSError:shutil.copyfile(src,path)
PY
python3 -Bu tools/build.py "$label" | tee logs/compile.log
python3 -Bu tools/audit.py "$label" | tee logs/audit.log
cmp "logs/$tag.sha256" "$PACKAGE/logs/$tag.sha256"
if [[ $mode = fresh ]];then
    bash tools/fresh.sh "$label"
else
    python3 -Bu tools/replay_clean.py "$label" | tee logs/replay.log
fi
python3 -Bu tools/coverage_check.py "$label" | tee "logs/$tag.passed"
if [[ $label = T.Ten ]];then
    cp "$PACKAGE/tests/VerifyTen.lean" tests/
    lean tests/VerifyTen.lean | tee logs/verify-ten.log
    grep -Fx 'inspection passed' logs/verify-ten.log
fi
echo "PASS $label"
