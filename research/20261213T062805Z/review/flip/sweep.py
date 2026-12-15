"""Numerical search for counterexamples to direct flip-improvement lemmas.
Only candidates for rigorous rechecking. This file handles the triangle case.
"""
import ctypes as C
from functools import lru_cache
from itertools import combinations
from collections import Counter
from heapq import heappush, heappop
from pathlib import Path
import sys, math
D=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(D/"atlas"))
from graphs import canonical,orientation,prim,orbit,trunks
from verify import Problem
import verify


def setup():
    verify.lib = C.CDLL(str(D/"review"/"flip"/"guess.so"))
    verify.lib.guess.argtypes = [C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_double,
                                 C.c_int,C.c_int,C.POINTER(C.c_double),C.POINTER(C.c_double)]


def flip(f):
    D=orientation(f)
    for (a,b),c in D.items():
        if a>b or b<3: continue
        e=D[b,a]
        if (c,e) in D or (e,c) in D: continue
        d=D.copy()
        del d[a,b],d[b,a]
        d.update(orientation([(c,a,e),(e,b,c)]))
        yield (a,b,c,e),canonical(d)


def peel(f):
    faces=list(f)
    while True:
        count=Counter(i for face in faces for i in face if i>=3)
        i=next((i for i,d in count.items() if d==3),None)
        if i is None:
            return canonical(orientation(faces))
        D=orientation(faces)
        x=next(a for a,b in D if b==i)
        y=D[i,x]
        z=D[i,y]
        assert D[i,z]==x
        faces=[face for face in faces if i not in face]+[(x,y,z)]


def growth(faces,r,ts,n):
    heads=[]
    def push(a,b,c):
        if b<0:
            val=c*ts[5+a+b]**2
        elif a<0:
            val=b*c/(b+c+2*math.sqrt(b*c))
        else:
            val=a*b*c/(a*b+b*c+c*a+2*math.sqrt(a*b*c*(a+b+c)))
        heappush(heads,(-val,a,b,c))
    for f in faces: push(*(r[i-3] if i>=3 else -1-i for i in sorted(f)))
    for j in range(n):
        neg,a,b,c=heappop(heads)
        v=-neg
        yield v
        if j+1<n:
            push(a,b,v);push(a,c,v);push(b,c,v)


@lru_cache(maxsize=10000)
def radii(f,ts):
    u,v=ts[1:]
    m=(len(f)-1)//2
    p=Problem(f,m)
    if verify.lib.guess(m,len(f),p.native,p.anchor,u,v,0,0,p.tmp,p.buf): raise ArithmeticError(f)
    x=list(p.buf)
    L=[sum(x[i]*x[j] for i,j in adj) for adj in p.links]
    R=[x[p.corner[j]]**2+(L[j-1]+L[j-2]-L[j])*(1-t*t)/(2*t) for j,t in enumerate(ts)]
    assert max(R)-min(R)<1.e-6*max(R),(R,f)
    return [xi*xi/R[0] for xi in x]


@lru_cache(maxsize=50000)
def score(f,ts,nmax):
    if f==((0,1,2),): f=((0,1,3),(0,3,2),(3,1,2))
    r = radii(f,ts)
    out=[0]*len(r)+[sum(rj*rj for rj in r)]
    for x in growth(f,r,ts,nmax-len(r)):
        out.append(out[-1]+x*x)
    return out


@lru_cache(maxsize=20000)
def topology(f):
    return [(edge,g,peel(g)) for edge,g in flip(f)]


def local(f,ts,nmax):
    n=(len(f)-1)//2
    base=score(f,ts,nmax)
    others=[score(h,ts,nmax) for _,_,h in topology(f)]
    return [max(z[j] for z in others)-base[j] for j in range(n,nmax+1)]


def param(angles):
    return tuple(math.tan((180-a)*math.pi/720) for a in angles)


def scan(end=7,extra=20):
    for n in range(3,end+1):
        group=trunks(n)
        print("n",n,len(group),flush=True)
        sym=[f for f in group if min(orbit(f))==f]
        for angles in ((60,60,60),(45,45,90),(30,60,90),(10,30,140),(5,15,160),(1,2,177),(1,89,90)):
            ts=param(angles)
            hits=[]
            for f in sym if angles[0]==60 else group:
                values=local(f,ts,n+extra)
                margin=min(values)
                if margin < -1.e-10:
                    hits.append((margin,values.index(margin)+n,values[0],prim(f,n),f))
            if hits:
                print("HIT",n,angles,len(hits),"direct",sum(hit[2]<-1.e-10 for hit in hits),
                      "prim",sum(hit[3] for hit in hits),min(hits),flush=True)
                for hit in hits:
                    if hit[2]<-1.e-10:
                        print("DIRECT",angles,hit,flush=True)
                        if hit[3]: return
                        break
            else: print("none", n, angles, flush=True)
            score.cache_clear();radii.cache_clear()


if __name__=="__main__":
    setup()
    scan(*map(int,sys.argv[1:]))
