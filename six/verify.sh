#!/usr/bin/env bash
# Reconstruct all project oleans from the supplied Lean sources. No generators.
set -euo pipefail
cd "$(dirname "$0")"
export PROJECT="$PWD"
export CACHE_DIR="${CACHE_DIR:-$HOME/.cache/melissen-lean-20261214}"
export UPSTREAM="${UPSTREAM:-$CACHE_DIR/malfatti}"
localonly=0
fresh=0
for flag in "$@";do
    case $flag in
       --local) localonly=1 ;;
       --fresh) fresh=1 ;;
       *) echo "usage: bash verify.sh [--local] [--fresh]" >&2; exit 2 ;;
    esac
done
mkdir -p .build logs "$CACHE_DIR"
unset LEAN_PATH LEAN_SRC_PATH
if [[ -d "$CACHE_DIR/lean-4.34.1-darwin_aarch64/bin" && "$(uname -ms)" == 'Darwin arm64' ]]; then
    export PATH="$CACHE_DIR/lean-4.34.1-darwin_aarch64/bin:$PATH"
fi
lean --version | tee logs/version.log | grep -F 'version 4.34.1,'
REV=30eb1dcb9c8e720dace16f857a967b0f4d967ed0
hash_check() {
    if command -v sha256sum >/dev/null; then sha256sum -c "$1"; else shasum -a 256 -c "$1"; fi
}
if [[ ! -e "$UPSTREAM" && $localonly = 0 ]]; then
    tmp=$(mktemp -d "$CACHE_DIR/source.XXXXXXXX")
    curl -fLSs --retry 2 "https://codeload.github.com/bence-hervay/malfatti/tar.gz/$REV" -o "$tmp/src.tar.gz"
    echo "1a76d5c68bd4f1fb6753dc3e0f85cec890a50a09dc31e6124b05fae42d4777d6  $tmp/src.tar.gz" | hash_check -
    mkdir -p "$UPSTREAM"
    tar -xzf "$tmp/src.tar.gz" --strip-components 1 -C "$UPSTREAM"
fi
test -d "$UPSTREAM/lean" || { echo "Missing upstream lean/ in $UPSTREAM" >&2; exit 2; }
export UPSTREAM="$(cd "$UPSTREAM" && pwd)"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-4}"
check_upstream() {
    (cd "$UPSTREAM" && hash_check "$PROJECT/upstream.sha256") >logs/upstream-integrity.log
}
check_upstream
if [[ $localonly = 0 ]]; then
    mods=$(grep -rhE '^import Mathlib' Bridge Six Independent "$UPSTREAM"/lean/{Definitions,Modules,Results} | awk '{print $2}' | sort -u)
    (
      cd "$UPSTREAM/lean"
      lake exe cache get $mods >"$PROJECT/logs/cache.log" 2>&1
      lake build Modules.CaseTree.CertTable >"$PROJECT/logs/table.log" 2>&1
      lake build Modules.CaseTree.Classify >"$PROJECT/logs/classify.log" 2>&1
      lake build >"$PROJECT/logs/upstream.log" 2>&1
    )
fi
check_upstream
(cd "$UPSTREAM/lean" && python3 -B scripts/check.py --no-build) >logs/upstream-audit.log 2>&1
echo "Upstream hashes and declaration audit passed"
LEAN_PATH="$(cd "$UPSTREAM/lean" && lake env printenv LEAN_PATH)"
export LEAN_PATH
test -n "$LEAN_PATH"
python3 -uB tools/verify.py 2>&1 | tee logs/clean.log
out=$(awk '/^fresh output /{print $3}' logs/clean.log | tail -1)
test -s "$out/Six/Result.olean"
bash tools/review.sh "$out" "$fresh" 2>&1 | tee logs/review.log
echo 'PASS verify.sh'

