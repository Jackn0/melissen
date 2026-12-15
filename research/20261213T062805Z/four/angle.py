"""Corner-gap proof for arbitrary irreducible triangulations.
No external numerical libraries in verification mode.
"""
import sector,sys,gzip
from sector import T,Q,ceil,isqrt,Solver,load
from heapq import heappush,heappop
from functools import lru_cache
from collections import Counter
from contextlib import nullcontext

def h(y,d,up):
    # y uses T, d uses Q, output uses Q.
    p=(ceil if up else int.__floordiv__)((T*T-y*y)*Q*Q,2*T*T*d)
    return min(Q,p+isqrt(p*p+(Q//T*y)**2)+int(up))

def evaluate(faces,n,last,X,Y,x,y):
    # Positive radius estimates. External disk represented by its bend.
    ds=[]
    for w in (-3,-2):
        links=[(i,j) for v,i,j in faces if v==w and i!=-2]
        def wall(U,z,up):
            main=sum(U[j] for i,j in links if i==-1)
            tail=sum(U[i]*U[j] for i,j in links if i>=0)
            return main+(ceil if up else int.__floordiv__)(z*tail,T*Q)
        ds.append((wall(X,x,False),wall(Y,y,True)))
    d0=max(Q,*[v[0] for v in ds])
    d1=min(v[1] for v in ds)
    if d0>d1: raise ArithmeticError('wall d')
    # Scalar t is monotone with y and d, h is monotone with y, antitone with d.
    q=h(y,d0,True)
    t0=x*(Q//T)*Q//h(x,d0,True)
    t1=min(Q,ceil(y*(Q//T)*Q,h(y,d1,False)))
    assert 0<=t0<=t1<=Q
    def grow(initial,slots,k,lower):
        val=[]
        z=sum(r*r for r in initial)
        val.append(z)
        if k==0:return val
        heap=[]
        def div(a,b):return ceil(a,b) if lower else a//b
        def push(a,b,c):
            if b==-1:
                if lower and t0==0:return
                t=t0 if lower else t1
                m=div(c*Q*Q,t*t)
            else:
                if a==-1:a=0
                m=a+b+c+2*(isqrt(a*b+b*c+c*a)+int(lower))
            heappush(heap,(m,a,b,c))
        for slot in slots:push(*slot)
        for it in range(k):
            m,a,b,c=heappop(heap)
            r=Q*Q//m if lower else ceil(Q*Q,m)
            z+=r*r;val.append(z)
            if it+1<k:
                push(a,b,m);push(a,c,m);push(b,c,m)
        return val
    g=grow([Q],[(-1,-1,Q),(-1,t1*t1//Q+1,Q),(-1,t1*t1//Q+1,Q)],last-1,True)
    r=[min(Q,ceil((p*q)**2,Q**3)) for p in Y]
    bends=[Q*Q//p for p in r]+[-1,-1,t0*t0//Q]
    slots=[tuple(bends[i] for i in face) for face in faces]
    u=grow(r,slots,last-n,False)
    for i,rhs in enumerate(u):
        if g[n-1+i]<=rhs:return False
    return True

def run(n,last,save,record=True):
    name=f'angle{n}-{last}.gz'
    tally=Counter()
    depth=0
    with (gzip.open(name,'wt' if save else 'rt',compresslevel=2) if record else nullcontext()) as stream:
        for graph,f in enumerate(load(n)):
            s=Solver(n,f)
            @lru_cache(maxsize=None)
            def pt(y,upper):
                X=s.make(y,upper)
                s.check(X,y,upper)
                return X
            def check(a,b,l):
                nonlocal depth
                depth=max(depth,l)
                if save:
                    X=pt(b,False);Y=pt(a,True)
                    passed=evaluate(s.f,n,last,X,Y,a,b)
                    if record:
                        if passed:print(*X,*Y,file=stream)
                        else:print('S',file=stream)
                else:
                    row=next(stream).split()
                    passed=row!=['S']
                    if passed:
                        pair=tuple(map(int,row))
                        X,Y=pair[:n],pair[n:]
                        s.check(X,b,False);s.check(Y,a,True)
                        if not evaluate(s.f,n,last,X,Y,a,b):raise ArithmeticError('leaf')
                if passed:
                    if any(x>y for x,y in zip(X,Y)):raise ArithmeticError("order")
                    tally['passed']+=1
                    return
                if b-a<2:raise ArithmeticError((n,graph,a,b))
                tally['split']+=1
                mid=(a+b)//2
                check(a,mid,l+1);check(mid,b,l+1)
            check(0,T,0)
            tally['core']+=1
        if not save and stream.read():raise ArithmeticError('extra witnesses')
    if tally['core']+tally['split']!=tally['passed']:raise ArithmeticError('cover')
    print('angle',n,'to',last,dict(tally),'depth',depth,flush=True)

if __name__=='__main__':
    save=sys.argv[1] in ('generate','run')
    if save:sector.dll=sector.library()
    for i in sys.argv[3:]:run(int(i),int(sys.argv[2]),save,sys.argv[1]!='run')
