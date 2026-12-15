#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -f "$tmp/dyadic.hpp" "$tmp/verify.cpp" "$tmp/replay"; rmdir "$tmp"' EXIT
sed 's/constexpr int B=36/constexpr int B=39/' edge/dyadic.hpp >"$tmp/dyadic.hpp"
sed 's@../../edge/dyadic.hpp@dyadic.hpp@;s/depth>=6/depth>=7/' review/wheel/proof.cpp >"$tmp/verify.cpp"
c++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined "$tmp/verify.cpp" -o "$tmp/replay"
"$tmp/replay"
