"""Exploratory only. Use three strip coefficients to evaluate spherical caps."""
from pathlib import Path
import sys, gzip
from heapq import heappush,heappop
import numpy as np
base=Path(__file__).resolve().parents[1]/'20261213T062805Z/four'
sys.path.insert(0,str(base))
import cores

def phi(k):
    h=np.hypot(k,1)
    return .5/(h*(h+k))
def rows(n):
    z=np.loadtxt(gzip.open(base/('axis%d.gz'%n),'rt')).reshape(-1,3,2,n)/(2**36)
    Z=z.mean(axis=2)**-2
    a,b,c=Z.transpose(1,0,2)
    t=np.sqrt(np.maximum(0,(a+b+c)**2-2*(a*a+b*b+c*c)+1))
    return np.stack([a,b,c,t],axis=2)

def view(x,y,z):
    return np.array([(1+x)/z,(1-x)/z,(x*x+y*y+z*z-1)/(2*z),-y/z])
def extra(k,ff,n):
    todo=[]
    def insert(a,b,c):
        s=np.sqrt(max(0.,a*b+b*c+c*a-1))
        heappush(todo,(a+b+c+2*s,a,b,c,s))
    for i,j,h in ff:insert(k[i],k[j],k[h])
    out=[]
    for j in range(n):
        v,a,b,c,s=heappop(todo)
        out.append(v)
        for p,q in ((a,b),(b,c),(a,c)):
            t=p+q+s
            heappush(todo,(p+q+v+2*t,p,q,v,t))
    return phi(np.array(out)).cumsum()
def sample(m,points,N=24):
    R=rows(m)
    ff=cores.read(m)
    best=-1,()
    for x,y,z in points:
        K=view(x,y,z)
        G=extra(K,[(0,1,2)],N)
        A=R@K
        Z=phi(A).sum(axis=1)
        ids=np.argsort(-Z)[:min(len(ff),10)]
        for j in ids:
            tail=extra(np.r_[K[:3],A[j]],ff[j],N-m)
            q=(Z[j]+np.r_[0.,tail])/G[m-1:]
            i=q.argmax()
            if q[i]>best[0]:best=float(q[i]),(x,y,z,int(j),int(i)+m)
    print("m",m,"largest tested ratio, point x/y/z, graph index, count",best,flush=True)
if __name__=='__main__':
    rng=np.random.default_rng(33057)
    pts=[(0.,0.,1.),(0.,0.,3**.5),(0.,0.,3.),(.99,0.,.01)]
    for j in range(250):
        x=rng.uniform(-1,1)
        z=10**rng.uniform(-2,2)
        y=0. if j%2==0 else -10**rng.uniform(-2,2)
        pts.append((float(x),float(y),float(z)))
    for m in range(3,11):
        sample(m,pts)

