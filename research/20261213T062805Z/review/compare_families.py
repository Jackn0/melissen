"""Cross-compare the fan generator with atlas/graphs.py. Not needed for replay."""
from fans import graph_families
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"atlas"))
from graphs import trunks

if __name__ == "__main__":
    for n,expected in graph_families(int(sys.argv[1]),True).items():
        actual=trunks(n)
        if expected != actual:
            raise ArithmeticError(f"Family mismatch at {n}")
        print("PASS exact match",n,len(expected),flush=True)
