"""Floating search only. Possible failure requires rigorous validation."""
import sys,gzip,json,ctypes as C,subprocess,math,signal
from collections import Counter
from functools import lru_cache
from pathlib import Path
from tempfile import TemporaryDirectory
D=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(D/'atlas'))
from graphs import canonical,orientation
def setup():
    global lib
    with TemporaryDirectory() as tmp:
       dest=Path(tmp)/"solve.so"
       subprocess.run(["c++","-std=c++17","-O3","-fPIC","-shared",str(D/"review/reembed/solve.cpp"),"-o",str(dest)],check=True,timeout=30)
       lib=C.CDLL(str(dest))
    lib.solve.argtypes=[C.c_int,C.POINTER(C.c_int),C.c_double,C.c_double,C.c_double,C.c_int,*[C.POINTER(C.c_double)]*3]

@lru_cache(maxsize=100000)
def evaluate(f,shape,ts):
    n=(len(f)-1)//2
    a,b,c=shape
    ff=(C.c_int*(3*len(f)))(*(j for t in f for j in t))
    m=len(ts);out=(C.c_double*m)();rr=(C.c_double*n)()
    co=lib.solve(n,ff,a,b,c,m,(C.c_double*m)(*ts),out,rr)
    if co:raise ArithmeticError(f)
    return tuple(rr),tuple(out)
@lru_cache(maxsize=20000)
def variations(f,degree=5):
    n=(len(f)-1)//2
    d=orientation(f)
    result=[]
    for x in range(3,n+3):
        i=next(u for u,v in d if v==x)
        ring=[i]
        while d[x,ring[-1]]!=i:ring.append(d[x,ring[-1]])
        if len(ring)>degree:continue
        rest=[t for t in f if x not in t]
        for j in range(len(ring) if len(ring)>4 else 2):
            r=ring[j:]+ring[:j]
            g=canonical(orientation(rest+[(r[0],r[l],r[l+1]) for l in range(1,len(r)-1)]))
            result.append((x,len(ring),r[0],g))
    return result
def roots(n):
    with gzip.open(D/'four'/f'core{n}.jsonl.gz','rt') as f:
        for line in f:yield tuple(map(tuple,json.loads(line)))
def test(f,shape,ts,mode=5):
    R,V=evaluate(f,shape,ts)
    options=[]
    for i,d,j,g in variations(f,mode):
        W,H=evaluate(g,shape,ts)
        options.append((R[i-3],d,i,j,[(h-v)/(t**.72) for h,v,t in zip(H,V,ts)],g))
    if not options:raise ArithmeticError(f)
    p=next((i for i,t in enumerate(ts) if t<min(R)),len(ts))
    if p>=len(ts):return
    for k in ("all","min","four","single","edge"):
        if k=="all":q=options
        if k=="min":q=[x for x in options if x[0]<min(R)+1e-10]
        if k=="four":q=[x for x in options if x[1]==4]
        if k=="single":
            q=options
            lo=max(min(x[4][p:]) for x in q)
            yield k,lo,p,q
            continue
        if k=="edge":q=[x for x in options if x[3]<3]
        if not q:continue
        lo,i=min((max(x[4][i] for x in q),i) for i in range(p,len(ts)))
        yield k,lo,i,q
def scan(n,mode=5,count=0):
    for shape in ((1,1,1),(0,1,1),(.2,.45,1),(.02,.02,1),(0,.001,1)):
        a,b,c=shape;g=1/(a+b+c+2*math.sqrt(a*b+b*c+c*a))
        ts=tuple(g*2**(-i/4) for i in range(4,37))
        stats=Counter();best={};total=0
        for idx,f in enumerate(roots(n)):
            if count and idx>=count:break
            total+=1
            for k,lo,j,Q in test(f,shape,ts,mode):
                if lo<-1e-9:stats[k]+=1
                if k not in best or best[k][0]>lo:best[k]=(lo,idx,j)
        print(n,shape,total,stats,best,flush=True)
        variations.cache_clear();evaluate.cache_clear()
if __name__=="__main__":
    signal.alarm(900)
    setup()
    for n in map(int,sys.argv[1:]):scan(n)
