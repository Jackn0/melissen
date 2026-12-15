"""Opposite diagonal after deleting a touching central disk. Exploratory."""
import sys
sys.path.insert(0,'../balance')
from coupled import *
def shape(u,v,w):
    # a_i=1/r_i where r_central=1, Ai=1/sqrt(1+a_i)
    a,b,c=u,v,w
    A,B,C=[1/np.sqrt(1+k) for k in (a,b,c)]
    goal=np.pi-np.arcsin(A*B)-np.arcsin(B*C)
    D=np.sin(goal)/np.sqrt(A*A+C*C+2*A*C*np.cos(goal))
    d=D**-2-1
    if goal>np.arcsin(A)+np.arcsin(C)+1e-10 or d<1e-6:return
    return np.array([a,b,c,d])
def qtest(X,M,deep=100):
    T=np.geomspace(1/deep,min(1,1/max(X)),M)
    def H(K):
        _,_,area,gap=ang(K)
        r=tree(K,T[0])**2
        v=np.searchsorted(r,T*T)
        sums=np.r_[np.cumsum(r[::-1])[::-1],0]
        return gap+(len(r)-v+.5)*T*T-sums[v]
    old=sum(H(np.array([X[i-1],X[i],1.])) for i in range(4))
    q=np.array([H(np.delete(X,i)) for i in range(4)])
    new=np.stack((q[0]+q[2],q[1]+q[3]))
    m=old/new.min(axis=0);k=m.argmin()
    return np.r_[m[k],np.min(old/new,axis=1),np.max((old/new).min(axis=1)),T[k],int(new[:,k].argmin())]
def test(n,limit=1,deep=100):
    rng=np.random.default_rng(402)
    values=[]
    for _ in range(n):
        x=shape(*np.exp(rng.uniform(np.log(.02),np.log(limit),size=3)))
        if x is None or max(x)>limit: continue
        v=qtest(x,100,deep)
        values.append(np.r_[v,x])
    y=np.array(values)
    print('n',len(y),limit,'min',y[y[:,0].argmin()],'single',y[y[:,3].argmin()],'fail',sum(y[:,0]<1),sum(y[:,3]<1),flush=True)
    return y
if __name__=='__main__':
    for L in [1,2,10,30]:test(7000,L)
