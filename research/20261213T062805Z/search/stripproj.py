import numpy as np
from math import sqrt
from trans import *
def basis(f):
    a,b,c=np.array(list(f)).T
    q=a+b
    s=np.sqrt(a*b+c*q)
    w=np.array(list(f.values()))
    return (q,s/q,a/q,w)
def samples(g,K):
    a,b,c=np.asarray(g)/bend(*g)
    G=expand([(a,b,c)],K);A=expand(octa(a,b,c),K)
    return basis(G),basis(A)
def asym(g,k):
    p=samples(g,k)
    def m(s):
        q,h,z,w=s
        return np.array([np.sum(w/np.sqrt(q)),np.sum(h*w),sum(w)])
    l=m(p[0]);r=m(p[1])
    return np.round(r/l,5)
def probe(b,L,w,z,e=0,J=180):
    q,h,a,M=b
    M=M[:,None];j=np.arange(1,J+1)
    y=q[:,None]*((h[:,None]-w+j)**2+(a[:,None]-z)**2-e**2)
    u=q[:,None]*((h[:,None]-w+j)**2+(1-a[:,None]-z)**2-e**2)
    vals=np.r_[y.ravel(),u.ravel()]
    weights=np.tile(np.repeat(M.ravel(),J),2)
    order=np.argsort(vals)
    v=vals[order];P=weights[order]
    c=np.r_[0,np.cumsum(P)]
    d=np.r_[np.cumsum((P/v**2)[::-1])[::-1],0]
    ix=np.searchsorted(v,L)
    assert all(L[-1]<x[-1] for x in y)
    tail=2*np.sum(M.ravel()/(3*q**2)/(h+J+.5-w)**3)
    return c[ix]+L**2*(d[ix]+tail)
def ratio(g,K,J=200):
    f,g=samples(g,K)
    L=np.geomspace(.05*K,100*K,100)
    out=[]
    for w,z,e in [(0.,0,0),(1.,0,0),(.5,.5,0),(.5,.125,.125),(.1,0,0),(.7,.1,0),(.5,0,0),(.3,.1,0)]:
        X=probe(f,L,w,z,e,J=J)
        Y=probe(g,L,w,z,e,J=J)
        out.append(round(float(min(Y/X)),5))
    return out
if __name__=='__main__':
    for g in [(1,1,1),(0,1,1),(.2,.6,1),(0,.01,1)]:
        for K in [10,20,30,40,50,75,100]:
            print(g,K,asym(g,K),ratio(g,K,J=int(11*sqrt(K)*bend(*g)**.5/sqrt(g[0]+g[1]))+5),flush=True)
