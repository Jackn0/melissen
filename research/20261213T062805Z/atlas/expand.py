from heapq import heappush,heappop
from math import isqrt
from functools import lru_cache
from graphs import trunks
import verify as vv
from verify import tA,T,Q,ceiling,Problem
from collections import Counter
import sys,ctypes as C

def divide(x,y,up):
    return ceiling(x,y) if up else x//y

def growth(seeds,ts,k,up):
    """Integral radius enclosure for the k largest in a forest of face trees.
    Seeds of the form (wall i=-1-i,wall j=-1-j,r), (wall,r,s) or (a,b,c).
    The scale of each ordinary entry is arbitrary but common.
    """
    if k==0:return []
    pool=[]
    def push(a,b,c):
        if b<0:
            r=divide(c*ts[5+a+b]**2,T*T,up)
        elif min(b,c)==0:
            r=0
        elif a<0:
            z=b*c
            r=divide(z,b+c+2*(isqrt(z)+int(not up)),up)
        elif a==0:
            r=0
        else:
            z=a*b*c
            r=divide(z,a*b+b*c+c*a+2*(isqrt(z*(a+b+c))+int(not up)),up)
        heappush(pool,(-r,a,b,c))
    for s in seeds:push(*s)
    chosen=[]
    for j in range(k):
        mr,a,b,c=heappop(pool)
        r=-mr
        chosen.append(r)
        if j+1<k:
            push(a,b,r);push(a,c,r);push(b,c,r)
    return chosen

@lru_cache(maxsize=20000)
def lower(s,n):
    v=T*T
    return [v]+growth([(-3,-2,v),(-3,-1,v),(-2,-1,v)],s,n-1,False)

def exterior(b,B,c,C):
    return B<c or b>tA(b,c,True) or T*T-B*C>T*(B+C)

def classify(p,n,b,B,c,C,X,Y):
    m=p.n
    s=(tA(B,C),b,c)
    t=(tA(b,c,True),B,C)
    seq=lower(s,n)
    small=seq[-1]
    if small*100>=64*T*T:
        return 'prefix'
    if X and Y and all(x<=y for x,y in zip(X,Y)):
        R=p.lower_scale_sq(X,Y,t)
        if min(Y)**2*T**2<=R*small:
            return 'size'
        U=[x*x for x in Y]
        if n>m:
            gaps=[]
            for face in p.f0:
                gaps.append(tuple(-1-i if i<3 else U[i-3] for i in face))
            add=growth(gaps,t,n-m,True)
            if add[-1]*T**2<=R*small:return 'add'
            U.extend(add)
        if sum(y*y for y in U)*T**4<R**2*sum(y*y for y in seq):
            return 'total'
    return None

def check(n,idx,f,trace=None):
    vv.Q=1<<(40 if n<8 else 76)
    m=(len(f)-1)//2
    p=Problem(f,m)
    stats=Counter()
    pt=lru_cache(40000)(p.approx)
    def part(b,B,c,C,depth):
        if exterior(b,B,c,C):
            stats['outside']+=1
            return
        X=pt(b,c,-1)
        Y=pt(B,C,1)
        which=classify(p,n,b,B,c,C,X,Y)
        if which:
            stats[which]+=1
            if trace:
                if which=='prefix':trace.write('P'+chr(10))
                else:trace.write(' '.join(map(str,(*X,*Y)))+chr(10))
            return
        if depth>45:
            raise ArithmeticError((b,B,c,C,X,Y,f))
        stats['split']+=1
        if trace:trace.write('S'+chr(10))
        stats['depth']=max(stats['depth'],depth+1)
        if B-b>=C-c:
            mid=(b+B)//2
            part(b,mid,c,C,depth+1);part(mid,B,c,C,depth+1)
        else:
            mid=(c+C)//2
            part(b,B,c,mid,depth+1);part(b,B,mid,C,depth+1)
    part(T*2//5,T,0,T,0)
    pt.cache_clear()
    print(n,m,idx,dict(stats),flush=True)

if __name__=='__main__':
    import gzip
    from contextlib import nullcontext
    vv.lib=C.CDLL(sys.argv[1])
    vv.lib.guess.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_double,C.c_int,C.c_int,C.POINTER(C.c_double),C.POINTER(C.c_double)]
    n=int(sys.argv[2])
    with (gzip.open(sys.argv[3],'wt',compresslevel=1) if len(sys.argv)>3 else nullcontext(None)) as trace:
        for m in range(3,n+1):
            for idx,f in enumerate(trunks(m)):check(n,idx,f,trace)
