"""Replay existing strip witnesses in this working directory."""
import sys
from pathlib import Path
import gzip
FOUR=Path(__file__).resolve().parents[1]/'four'
sys.path.insert(0,str(FOUR))
import sector,cores
read0=gzip.open
def use_source(path,mode='rb',*args,**kwargs):
    if 'r' not in mode:raise ValueError(mode)
    return read0(FOUR/path,mode,*args,**kwargs)
gzip.open=use_source
for arg in map(int,sys.argv[1:]):sector.strip(arg,False)
