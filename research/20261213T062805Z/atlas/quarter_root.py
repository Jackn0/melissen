"""After endcap/QUARTER.md, accelerated root primitive comparison, using the same interval lemma as expand.py.
A core of m disks and recursive descendants. Test all requested counts at once.
"""
from pathlib import Path
import sys, ctypes as C
from collections import Counter
from functools import lru_cache
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"four"))
import cores
from expand import lower, growth, exterior
import verify as vv
from verify import T, Problem, tA
from time import monotonic

vv.Q = 1 << 76
V = T*T
def run(f,m,n0,n1,stats,trace=None):
    p=Problem(f,m)
    pt=lru_cache(10000)(p.approx)
    def accept(b,B,c,C):
        low=(tA(B,C),b,c)
        greedy=lower(low,n1)
        if n1>=11 and 4*greedy[-1]>=V:
            return "width",None,None
        Y=pt(B,C,1)
        if not Y:return None
        if min(Y)**2*V<=vv.Q**2*greedy[-1]:
            return "y",None,Y
        X=pt(b,c,-1)
        if not X or any(x>y for x,y in zip(X,Y)):return None
        high=(tA(b,c,True),B,C)
        scale=p.lower_scale_sq(X,Y,high)
        least=min(Y)**2
        if least*V<=scale*greedy[-1]:
            return "size",X,Y
        radii=[x*x for x in Y]
        add=[]
        if m<n1:
            gaps=[tuple(-1-i if i<3 else radii[i-3] for i in face) for face in p.f0]
            add=growth(gaps,high,n1-m,True)
        base=sum(x*x for x in radii)
        ref=sum(x*x for x in greedy[:m])
        for k in range(m,n1+1):
            if k>m:
                new=add[k-m-1]
                base+=new**2
                least=min(least,new)
                ref+=greedy[k-1]**2
            if k>=n0 and least*V>scale*greedy[k-1] and base*V**2>=scale**2*ref:return None
        return "area",X,Y
    def part(b,B,c,C,depth):
        if exterior(b,B,c,C):
            stats["outside"]+=1
            return
        item=accept(b,B,c,C)
        if item:
            result,X,Y=item
            stats[result]+=1
            if trace:print(result,*(X or ()),*(Y or ()),file=trace)
            return
        if depth>45:raise ArithmeticError((b,B,c,C,f))
        stats["split"]+=1
        if trace:print("S",file=trace)
        stats["depth"]=max(stats["depth"],depth+1)
        if B-b>=C-c:
            mid=(b+B)//2
            part(b,mid,c,C,depth+1)
            part(mid,B,c,C,depth+1)
        else:
            mid=(c+C)//2
            part(b,B,c,mid,depth+1)
            part(b,B,mid,C,depth+1)
    part(T*2//5,T,0,T,0)
    stats["graphs"]+=1
    pt.cache_clear()

def setup(path):
    vv.lib=C.CDLL(path)
    vv.lib.guess.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_double,C.c_int,C.c_int,C.POINTER(C.c_double),C.POINTER(C.c_double)]

if __name__=="__main__":
    import argparse,gzip
    from contextlib import nullcontext
    parser=argparse.ArgumentParser()
    parser.add_argument("so")
    parser.add_argument("m",type=int)
    parser.add_argument("n0",type=int)
    parser.add_argument("n1",type=int)
    parser.add_argument("--start",type=int,default=0)
    parser.add_argument("--end",type=int)
    parser.add_argument("--trace")
    args=parser.parse_args()
    setup(args.so)
    start=monotonic()
    fs=cores.read(args.m)
    stop=args.end if args.end is not None else len(fs)
    counts=Counter()
    print("start",args.m,args.n0,args.n1,len(fs),args.start,stop,flush=True)
    with (gzip.open(args.trace,"wt",compresslevel=1) if args.trace else nullcontext(None)) as trace:
        for idx in range(args.start,stop):
            run(fs[idx],args.m,args.n0,args.n1,counts,trace)
            if (idx+1)%200==0:print("progress",idx+1,round(monotonic()-start,2),dict(counts),flush=True)
    checks=sum(counts[k] for k in ("area","width","size","y","outside"))
    if counts["graphs"]+counts["split"]!=checks:raise ArithmeticError("leaf count")
    print("done",args.m,args.n0,args.n1,args.start,stop,round(monotonic()-start,2),dict(counts),flush=True)

