"""Run from this folder with m values.  The launcher checks unpacking and binary exit status."""
from pathlib import Path
from subprocess import run
from gzip import open as gzopen
import sys
FOUR=Path(__file__).resolve().parents[1]/'four'
sys.path.insert(0,str(FOUR))
from cores import primitive
for n in map(int,sys.argv[1:]):
    with gzopen(FOUR/f'core{n}.jsonl.gz','rb') as f:
        run(['./tc6_fast',str(n),str(primitive(n))],input=f.read(),check=True)
