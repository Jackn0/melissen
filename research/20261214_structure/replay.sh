#!/bin/sh
# Run from any directory. Requires a C++17 compiler and python3.
set -eu
cd "$(dirname "$0")"
root=$(pwd)
src="$root/../20261213T062805Z/search"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for f in base ninth mix; do
    c++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined "$root/cert/$f.cpp" -o "$work/$f"
    "$work/$f" > "$work/$f.log"
    diff -u "$root/cert/$f.log" "$work/$f.log"
    echo "PASS $f"
done
for f in verify quarter; do
    python3 -B "$root/cert/$f.py" > "$work/$f.log"
    diff -u "$root/cert/$f.log" "$work/$f.log"
    echo "PASS $f"
done
if [ "${1:-}" = "--upstream" ]; then
    cd "$work"
    python3 -B "$src/arc_pre.py" 3 4 5 6 7 8 9 10
    c++ -std=c++17 -O3 -Wall -Wextra -ftrapv "$src/arc_convex.cpp" -o arc
    ./arc 128 axis3.in axis4.in axis5.in axis6.in axis7.in axis8.in axis9.in axis10.in > arc.log
    diff -u "$root/cert/arc.log" arc.log
    echo "PASS arc"
    c++ -std=c++17 -O3 -Wall -Wextra -ftrapv "$src/l128.cpp" -o l128
    ./l128 > l128.log
    cut -d' ' -f1-8 "$root/cert/l128.log" > ref
    cut -d' ' -f1-8 l128.log > out
    diff -u ref out
    echo "PASS l128"
    cd "$root"
fi
python3 -B "$root/audit.py"
