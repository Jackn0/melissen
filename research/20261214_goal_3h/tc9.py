"""Run from this folder with m values.  The launcher checks unpacking and binary exit status."""
from pathlib import Path
from subprocess import run
from gzip import open as gzopen
import sys
FOUR=Path(__file__).resolve().parents[1]/'20261213T062805Z'/'four'
sys.path.insert(0,str(FOUR))
from cores import primitive
for n in map(int,sys.argv[2:]):
    with gzopen(FOUR/f'core{n}.jsonl.gz','rb') as f:
        run([sys.argv[1],str(n),str(primitive(n))],input=f.read(),check=True)
