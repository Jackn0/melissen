"""Numerical worst-threshold comparison of physical fan alternatives."""
import search
from choices import *
from graphs import prim
from itertools import islice
def init():
    setup()
    search.lib.cuts.argtypes=[C.c_int,C.POINTER(C.c_int),*[C.c_double]*3,C.c_int,C.POINTER(C.c_int),C.c_double,C.c_double,C.POINTER(C.c_double)]
def costs(f,shape,rr,x,span=10):
    n=len(rr)
    D=orientation(f)
    i=next(u for u,v in D if v==x)
    ring=[i]
    while D[x,ring[-1]]!=i:ring.append(D[x,ring[-1]])
    rest=[t for t in f if x not in t]
    d=len(ring) if len(ring)>4 else 2
    if d>12 or len(ring)<4:raise ArithmeticError('degree')
    def flatten():
        for j in range(d):
            r=ring[j:]+ring[:j]
            for e in rest+[(r[0],r[l],r[l+1]) for l in range(1,len(r)-1)]:
                for u in e:yield u-(u>x)
    ff=(C.c_int*(6*n+3))(*(i for t in f for i in t))
    gg=(C.c_int*(d*(6*n-3)))(*flatten())
    out=(C.c_double*(d+2))()
    code=search.lib.cuts(n,ff,*shape,d,gg,rr[x-3],span,out)
    if code:raise ArithmeticError(code)
    return tuple(out)
def angles(a,b):
    c=180-a-b
    return tuple(-math.radians(x) for x in (a,b,c))
def domain(kind):
    if kind=='L':
        return random.choice([(0,1,1),(1,1,1),(.05,.05,1),(0,.01,1),(.22,.58,1),(.04,.78,1)])
    if kind=='W':
        return (-math.radians(random.choice([3,10,30,60,90,120,145,170])),0,1)
    s=random.choice([(60,60),(30,60),(90,45),(22,123),(5,10),(5,65),(5,130),(75,10)])
    return angles(*s)
def sweep(kind,m,n=2000,s=12):
    z=Counter();worst={}
    random.seed(987+m)
    for idx,f in enumerate(islice(roots(m),n)):
        shape=domain(kind)
        try:
            rr,_=evaluate(f,shape,())
            i=rr.index(min(rr))+3
            res=costs(f,shape,rr,i,s)
        except ArithmeticError as err:
            z["error"]+=1
            continue
        d=len(res)-2;z[d]+=1
        if res[0]<-1.e-8:
            z[d,'bad']+=1
            if max(res[2:])<0:z[d,'all']+=1
        if d not in worst or res[0]<worst[d][0]:
            worst[d]=(res[0],idx,shape,res[1:],f)
    print(kind,m,n,z,{d:(x[0],x[1]) for d,x in worst.items()},flush=True)
    for d,x in worst.items():
        if x[0]<0:print('bad',d,x,flush=True)
    evaluate.cache_clear()
if __name__=='__main__':
    signal.alarm(900)
    init()
    for kind in sys.argv[1]:
        for m in map(int,sys.argv[2:]):sweep(kind,m,9000)
