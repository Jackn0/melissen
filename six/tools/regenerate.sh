#!/usr/bin/env bash
# Regenerate tables from gzipped integer witnesses in a scratch directory.
# Does not run any numerical solver or change the proof directory.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
mkdir -p .build
tmp=$(mktemp -d "$root/.build/regenerate-XXXXXXXX")
cd "$tmp"
mkdir -p Six certs
ln -s "$root/certs/n5" certs/n5
ln -s "$root/certs/n6" certs/n6
for n in 5 6; do python3 -B "$root/tools/table.py" "$n" 48; done
for m in book symbolic levels; do python3 -B "$root/tools/$m.py"; done
for n in 5 6; do
    cmp "certs/table$n.json" "$root/certs/table$n.json"
    cmp "certs/catalog$n.json" "$root/certs/catalog$n.json"
    diff -qr "Six/Tab$n" "$root/Six/Tab$n"
done
echo 'PASS identical .lean tables and cell proof scripts'

