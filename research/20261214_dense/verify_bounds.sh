#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
src=../20261213T062805Z/search
sed -e '/^int main(int argc/,$d' -e 's@#include "octa_finite.cpp"@#include "../20261213T062805Z/search/octa_finite.cpp"@' "$src/strip_aux.cpp" > "$tmp/helper.hpp"
diff -u helper.hpp "$tmp/helper.hpp"
c++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined tail.cpp -o "$tmp/tail"
"$tmp/tail"
c++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined "$src/strip_aux.cpp" -o "$tmp/strip_aux"
"$tmp/strip_aux" 1 5 650
# gamma() alone has no SymPy dependency. Keep just the stdlib imports + gamma.
sed -e '/^from tri_quarter import/d' -e '/^def thin()/,$d' "$src/strip_aux.py" > "$tmp/gamma.py"
echo 'gamma()' >> "$tmp/gamma.py"
python3 -B "$tmp/gamma.py"
