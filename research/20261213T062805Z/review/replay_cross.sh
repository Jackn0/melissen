#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -f "$tmp/dyadic.hpp" "$tmp/verify.cpp" "$tmp/replay" "$tmp/c.py"; rmdir "$tmp"' EXIT
sed 's/constexpr int B=36/constexpr int B=38/' edge/dyadic.hpp >"$tmp/dyadic.hpp"
sed 's@../edge/dyadic.hpp@dyadic.hpp@' search/cross_low.cpp >"$tmp/verify.cpp"
sed 's/T=1<<52;D=128/T=1<<58;D=160/' search/cross_small.py >"$tmp/c.py"
python3 -B "$tmp/c.py"
c++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined "$tmp/verify.cpp" -o "$tmp/replay"
for i in 1 2 3 4;do for j in 0 1;do "$tmp/replay" "$i" "$j" 12; done; done
