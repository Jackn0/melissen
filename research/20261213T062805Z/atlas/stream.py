"""Memory-bounded enumeration for next level using four/cores.py re-rooting."""
from pathlib import Path
import sys,json,gzip
from time import monotonic
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"four"))
import cores
folder=Path(cores.__file__).parent
def pack(f):
    return bytes(i for face in f for i in face)
def unpack(s):
    return tuple(zip(s[::3],s[1::3],s[2::3]))
def read(n,start=0,end=None):
    with gzip.open(folder/f'core{n}.jsonl.gz','rt') as file:
        for i,r in enumerate(file):
            if end is not None and i>=end:return
            if i>=start:yield tuple(map(tuple,json.loads(r)))
def gen(m):
    a=monotonic();seen=set();n=0
    for n,f in enumerate(read(m-1),1):
        for E in cores.split(f,m):
            if pack(cores.canonical(E)) in seen:continue
            for D in (E,{(b,a):c for (a,b),c in E.items()}):
                for x,y in D:
                    seen.add(pack(cores.canonical(D,x,y)))
        if n%10000==0:print(n,len(seen),round(monotonic()-a,1),flush=True)
    if n!=cores.primitive(m-1) or len(seen)!=cores.primitive(m):raise ArithmeticError((n,m,len(seen),cores.primitive(m)))
    with gzip.open(folder/f'core{m}.jsonl.gz','wt',compresslevel=2) as h:
        for f in sorted(seen):print(json.dumps(unpack(f),separators=(',',':')),file=h)
    print('done',m,len(seen),round(monotonic()-a,2))
if __name__=='__main__':gen(int(sys.argv[1]))

