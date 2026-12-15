"""Wedge gaps, finite irreducible core, arbitrary greedy descendants.
External radius 1. Threshold interval [1/8,1/6]. No floating-point acceptance.
"""
from math import isqrt
from pathlib import Path
from functools import lru_cache
from collections import Counter
import sys,time,ctypes as C
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'four'))
import sector
from sector import T,Q,Solver,ceil,load
from angle import h
D=Q*Q
lo_tau=D//64
def evaluate(faces,n,X,Y,x,y,stats):
    r=[min(Q,ceil((z*y)**2,Q*T*T)) for z in Y]
    top=min(ceil(D,36),min(r)**2)
    if top<=lo_tau:return 'small'
    costs=[]
    roots=[]
    for w in (-3,-2):
        links=[(i,j) for v,i,j in faces if v==w and i!=-2]
        def wall(U,z,up):
            main=sum(U[j] for i,j in links if i==-1)
            tail=sum(U[i]*U[j] for i,j in links if i>=0)
            return main+(ceil if up else int.__floordiv__)(z*tail,T*Q)
        costs.append((wall(X,x,False),wall(Y,y,True)))
        for i,j in links:
            a=Q*T if i==-1 else Y[i]*y
            b=Y[j]*y
            v=ceil((a*b)**2,Q*T*T*(a+b)**2)
            if v*v>lo_tau:roots.append(v*v)
    for j,k,l in faces:
        if j<-1:continue
        a=Q if j==-1 else r[j]
        b=r[k];c=r[l];abc=a*b*c
        v=ceil(abc,a*b+b*c+c*a+2*isqrt(abc*(a+b+c)))
        if v*v>lo_tau:roots.append(v*v)
    d0=max(Q,*[v[0] for v in costs]);d1=min(v[1] for v in costs)
    if d0>d1:return 'outside'
    z0=x*(Q//T)*Q//h(x,d0,True)
    z1=min(Q,ceil(y*(Q//T)*Q,h(y,d1,False)))
    if z0>z1:return 'outside'
    q0=z0*z0//Q;q1=ceil(z1*z1,Q)
    a0=Q*x*x//(T*T);a1=ceil(Q*y*y,T*T)
    b0=Q*z0*z0//((Q+z0)**2)
    m= d0*h(x,d1,False)*(Q+a0)//(Q*(Q+q1))
    if q0<Q:m=max(m,Q*(D-a1*a1)//(D-q0*q0))
    powers=[]
    P=Q
    for _ in range(n):
        if m<=0:break
        powers.append(min(Q,m*Q//P))
        m-=P
        P=ceil(P*q1*q1,D)
    def check(extra):
        entries=[(v,-Q) for v in roots]
        for q,w in [(q0,1),(b0,2)]:
            for _ in range(extra):
                z=q*q
                if z<=lo_tau:break
                entries.append((z,w*Q))
                v=ceil(a1*a1*z,D)
                if v>lo_tau:entries.append((v,-w*Q))
                q=q*q0//Q
            for frac in powers:
                if q*q<=lo_tau:break
                entries.append((q*q,w*frac));q=q*q0//Q
        stats['events']+=len(entries)
        entries.extend([(lo_tau,0),(top,0)])
        constant=-sum(v*v for v in r)*Q
        slope=n*Q
        for z,w in sorted(entries,reverse=True):
            if z<=top and constant+slope*z<=0:return False
            constant+=w*z;slope-=w
        return True
    for e in (0,2,8):
        if check(e):return 'gap%d'%e
def run(n):
    stats=Counter()
    start=time.monotonic()
    for graph,f in enumerate(load(n)):
        s=Solver(n,f)
        @lru_cache(maxsize=3000)
        def pt(y,upper):
            X=s.make(y,upper)
            s.check(X,y,upper)
            return X
        def visit(a,b,dep):
            stats['depth']=max(stats['depth'],dep)
            X=pt(b,False);Y=pt(a,True)
            if any(x>y for x,y in zip(X,Y)):raise ArithmeticError('order')
            ans=evaluate(s.f,n,X,Y,a,b,stats)
            if ans:
                stats[ans]+=1
                return
            if b-a<2:raise ArithmeticError((n,graph,a,b,f))
            stats['split']+=1
            m=(a+b)//2
            visit(a,m,dep+1);visit(m,b,dep+1)
        visit(T//3,T,0)
        pt.cache_clear()
        stats['maps']+=1
        if (graph+1)%500==0:
            print('partial',n,graph+1,dict(stats),time.monotonic()-start,flush=True)
    if stats['maps']+stats['split']!=sum(stats[k] for k in ('outside','small','gap0','gap2','gap8')):raise ArithmeticError('cover')
    print('PASS',n,dict(stats),time.monotonic()-start,flush=True)
if __name__=='__main__':
    dll=C.CDLL(str(Path(__file__).resolve().parent/'wguess.so'))
    dll.predict.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_int,C.POINTER(C.c_double)]
    sector.dll=dll
    for n in map(int,sys.argv[1:]):run(n)
