"""Numerical comparisons in L, no implication of rigorous inequalities."""
from explore import *
import numpy as np
pi=math.pi
def face(s,ts):
    # Return H per threshold, and derivative w.r.t. log r_i^2, in argument order
    k=np.array(s,dtype=float)
    h=1/math.sqrt(k[0]*k[1]+k[0]*k[2]+k[1]*k[2])
    b=np.array([(h-math.atan(z*h)/z)/z/pi if z else 0. for z in k])
    vals=np.array([sum(b)+.5*t**2 for t in ts])
    G=np.array([b]*len(ts))
    top=1/min(ts)
    def go(k,weights):
        a,b,c=k
        w=math.sqrt(a*b+a*c+b*c)
        x=a+b+c+2*w
        if x>top*(1+1e-10):return
        q=np.array([a*(1+(b+c)/w),b*(1+(a+c)/w),c*(1+(a+b)/w)]) @ weights/x
        for j,t in enumerate(ts):
            if 1/x>=t*(1-1e-11):
                vals[j]-=1/x**2-t*t
                G[j]-=q/x**2
        if x+min(a+b,b+c,c+a)+2*w>top*1.000001:return
        for i in range(3):
            new=k.copy()
            V=weights.copy()
            new[i]=x
            V[i]=q
            go(new,V)
    go(k,np.eye(3))
    return vals,G

def measure(f,s,tts):
    n=(len(f)-1)//2
    rs=S.evaluate(f,s,())[0]
    i=rs.index(min(rs))+3
    opts=list(alt(f,i))
    if not opts:return
    rim=opts[0][0]|{0,1,2}
    scale=min(rs)
    ts=tuple(t*scale for t in tts)
    v=np.array(s+tuple(1/r for r in rs))
    M=len(v)
    L=np.zeros((M,M))
    U=np.zeros(len(ts))
    H=U.copy()
    B=np.zeros((len(ts),M))
    for a in f:
        ks=v[list(a)]
        cost,G=face(ks,ts)
        if i in a:
            H+=cost
            continue
        B[:,list(a)]+=G
        U+=cost
        h=1/math.sqrt(sum(b*c for b,c in itertools.combinations(ks,2)))
        for j,k in itertools.combinations(a,2):
            y=v[j]*v[k]*h/(v[j]+v[k])
            L[j,j]+=y;L[k,k]+=y;L[j,k]-=y;L[k,j]-=y
    free=sorted(set(range(M))-rim-{i})
    L[list(rim)+[i],:]=np.eye(M)[list(rim)+[i],:]
    hyp=[]
    for j,(ring,g) in enumerate(opts):
        r,w=S.evaluate(g,s,ts)
        p=s+tuple(1/y for y in r)
        newH=sum(face([p[k] for k in a],ts)[0] for a in g[-2:])
        p=np.insert(p,i,1)
        x=np.divide(v,p,out=np.ones_like(v),where=(p!=0))
        x[free+[i]]=0
        y=np.linalg.solve(L,x*x)
        z=np.linalg.solve(L,x)
        w0=S.evaluate(f,s,ts)[1]
        t0=np.array(w)-np.array(w0)
        if min(r)<max(ts):
            t0-=np.array([sum(max(0.,t*t-l*l) for l in r) for t in ts])
        hg=H-newH
        assert np.max(B @ (np.divide(v,p,out=np.ones_like(v),where=(p!=0))**2-1)-(B @ (z*z-1)))<2.e-8
        hyp.append(np.array([t0,hg-B@(y-1),hg-B@(z*z-1),hg-B@(np.divide(v,p,out=np.ones_like(v),where=(p!=0))**2-1),hg]))
    return np.array(hyp)/scale**2

def sweep():
 S.setup()
 ts=(1.,.9,.8,.7,.5,.25,.125)
 for s in ((1,1,1),(0,.02,1)):
    for n in range(3,13):
        T=[]
        for f in itertools.islice(S.roots(n),380):
            x=measure(f,s,ts)
            if x is not None:T.append(x)
        Z=np.array(T)
        z=Z.max(axis=1)
        print(s,n,len(T),np.count_nonzero(np.min(z,axis=2)<-1e-8,axis=0),'min',z.min(axis=(0,2)).round(6),'min mean',Z.mean(axis=1).min(axis=(0,2)).round(6),flush=True)
if __name__=='__main__':sweep()

