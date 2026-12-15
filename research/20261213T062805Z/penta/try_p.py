"""Exploratory corner cancellation for pentagonal bipyramid T."""
import sys,numpy as np
sys.path.insert(0,'../balance')
from coupled import *
def shape(v,d):
    M=1-d*d;K=M+v*v
    r=np.array([v/(2-v)*(1+d)/(1-d), v/(2-v)*(1-d)/(1+d), M/(v*(2-v)*K), M*v/((2-v)*K)])
    L=2*np.array([v+d,v-d,1-v])/((2-v)*np.sqrt(K))
    if r.max()>1+1e-14:return
    D=1-r[:3];A=np.hypot(D,L)
    q=(L/(D+A))**2
    w=(1+r[:3])*(A+D)**2/(4*A)
    return r,L,q,w
def faces(r):
    a,b,c,d=1/r
    return [np.array(m) for m in [(0,a,c),(0,b,c),(0,a,d),(0,b,d),(a,c,d),(b,c,d)]]
def check(v,d,S):
    out=shape(v,d)
    if not out:return
    r,_,q,w=out
    new=S*S
    def H(D):
        r=tree(D,min(S))**2; i=np.searchsorted(r,new)
        return ang(D)[-1]+(len(r)-i+.5)*new-np.r_[np.cumsum(r[::-1])[::-1],0][i]
    def P(m):
        if m<1e-5:return np.zeros_like(S)
        return 2*H(np.array([0,1,1/m]))-np.maximum(new-m*m,0)
    def J(m,n,w):
        return np.minimum(new,m*m*n*n)-(1-w)*np.minimum(new,n*n)-w*np.minimum(new,n**4)
    a=sum(H(k) for k in faces(r))
    b=sum(j*P(n) for j,n in zip(w,q))
    j=sum(J(m,n,p) for m,n,p in zip(r,q,w))
    excess=np.maximum(0,new[None,:]-r[:,None]**2).sum(axis=0)
    z=(a-b-excess)/P(1)
    t=(a-b+j-excess)/P(1)
    return r,q,w,z,t
def explore(n,s):
    S=np.geomspace(.001,.999,s)
    v=[]
    for u in np.linspace(.500001,.999999,n):
        for a in np.linspace(0,1-u-1e-9,n):
            z=check(u,a,S)
            if z is None:continue
            r,q,w,y,t=z
            v.append(np.r_[u,a,min(r),max(q-r[:3]),min(y),S[y.argmin()],min(t),S[t.argmin()],t[0],max(w)])
    m=np.array(v)
    for i in [2,3,4,6,8,9]:
        q=m[m[:,i].argsort()]
        print(i,np.round(q[0],5),np.round(q[-1],5))
    for a,b in [(0,.01),(.01,.12),(.12,.25),(.25,.5),(.5,1)]:
        print(a,b,sum((m[:,7]>=a)&(m[:,7]<b)&(m[:,6]<0)))
if __name__=='__main__':explore(int(sys.argv[1]),250)
