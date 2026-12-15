"""Numerical check of local choices at a minimum disk."""
from search import *
import random
def minimum_variations(f,shape,ts):
    R,V=evaluate(f,shape,ts)
    X=min(range(len(R)),key=R.__getitem__)+3
    neighbors=[]
    curv=list(shape)+[1/r for r in R]
    for i,d,j,g in variations(f,5):
        if i!=X:continue
        RR,W=evaluate(g,shape,ts)
        yield d,j,g,[(w-v)/(t**.72) for w,v,t in zip(W,V,ts)]
def oriented(f,shape,ts):
    R,V=evaluate(f,shape,ts)
    X=min(range(len(R)),key=R.__getitem__)+3
    d=orientation(f)
    i=next(u for u,v in d if v==X)
    ring=[i]
    while d[X,ring[-1]]!=i:ring.append(d[X,ring[-1]])
    if len(ring)>5:return
    curv=list(shape)+[1/r for r in R]
    P=[1+min(R)*curv[r] for r in ring]
    if len(ring)==4:
        x=[P[0]*P[2],P[1]*P[3]]
    else:x=P
    M=list(minimum_variations(f,shape,ts))
    p=next((i for i,t in enumerate(ts) if t<min(R)),len(ts))
    if p==len(ts):return
    g=max(range(len(x)),key=x.__getitem__)
    values=[u[3][p:] for u in M]
    always=max(min(z) for z in values)
    ok=min(max(z[i] for z in values) for i in range(len(ts)-p))
    fixed=min(values[g]);allpass=min(min(z) for z in values)
    return (len(ring),[always,ok,fixed,allpass],shape,p,g,P,R,ring,M,f)
def examine(m,n):
    best={};stats=Counter();worst={}
    random.seed(713+m)
    for idx,f in enumerate(roots(m)):
        if idx>=n:break
        shape=random.choice([(0,1,1),(1,1,1),(.05,.05,1),(.22,.58,1)])
        a,b,c=shape;g=1/(a+b+c+2*math.sqrt(a*b+b*c+c*a))
        ts=tuple(g*2**(-i/4) for i in range(6,38))
        D=oriented(f,shape,ts)
        if not D:continue
        d=D[0];stats[(d,"count")]+=1
        for k,x in enumerate(D[1]):
            key=d,k
            if key not in best or best[key]>x:best[key]=x;worst[key]=D
            if x<-1e-8:stats[key]+=1
    print(m,n,stats,best,flush=True)
    for key,x in worst.items():
        if key[1]<3 and best[key]<-1e-8:print("counter",key,x,flush=True)
    variations.cache_clear();evaluate.cache_clear()
if __name__=="__main__":
    signal.alarm(800)
    setup()
    for m in map(int,sys.argv[1:]):examine(m,10000)
