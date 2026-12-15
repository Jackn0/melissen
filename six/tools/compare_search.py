from pathlib import Path
import gzip
root=Path(__file__).resolve().parent.parent
target=root/'.build/discovery'
a=[p.relative_to(root) for p in root.glob('certs/n?/*.json.gz')]
b=[p.relative_to(target) for p in target.glob('certs/n?/*.json.gz')]
if not a or sorted(a)!=sorted(b):raise RuntimeError("mismatched filenames")
for p in a:
    if gzip.decompress((root/p).read_bytes()) != gzip.decompress((target/p).read_bytes()):
        raise RuntimeError(p)
print("PASS same decompressed integer certificate data for",len(a),"trees")

