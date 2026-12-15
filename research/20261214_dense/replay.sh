#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/run"
ln -s "$(cd ../20261213T062805Z && pwd)" "$work/20261213T062805Z"
cp audit.py variation.py "$work/run"
(cd "$work/run" && python3 -B audit.py --emit > audit.log)
for f in audit.log Margins.lean margins.tsv; do
    diff -u "$f" "$work/run/$f"
    echo "PASS $f"
done
python3 -B exposure.py > "$work/exposure.log"
diff -u exposure.log "$work/exposure.log"
echo 'PASS exposure.log'
sh verify_bounds.sh > "$work/tail.log"
diff -u tail.log "$work/tail.log"
echo 'PASS tail.log'
sh check_lean.sh > "$work/lean.log"
grep -v '^Lean (version' lean.log > "$work/ref"
grep -v '^Lean (version' "$work/lean.log" > "$work/out"
diff -u "$work/ref" "$work/out"
echo 'PASS both Lean files'
