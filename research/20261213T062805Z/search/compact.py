"""Pack the n=3,...,8 irreducible core lists for core_scan.cpp."""
from json import loads
for n in range(3,9):
    with open('core%d.jsonl'%n) as f:
        for line in f:print(n,*(v for face in loads(line) for v in face))
