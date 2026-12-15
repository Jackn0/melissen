"""Experimental transport feasibility for threshold inequalities."""
import numpy as np
import scipy.optimize as so
import scipy.sparse as sp
from math import sqrt
from collections import Counter
from itertools import product

def bend(a,b,c):
    return a+b+c+2*sqrt(a*b+b*c+c*a)
def pair(a,b,c):
    return (a+b,a+c,b+c)
def child(a,b,c):
    d=bend(a,b,c)
    return [(a,b,d),(a,c,d),(b,c,d)]
def expand(roots,K):
    out=Counter()
    q=list(roots)
    while q:
        a,b,c=sorted(q.pop())
        d=bend(a,b,c)
        if d<=K:
            q.extend([(a,b,d),(a,c,d),(b,c,d)])
        else:
            out[(a,b,c)]+=1
    return out
def octa(a,b,c):
    s=sqrt(a*b+b*c+c*a); z=2*(a+b+c)+2*sqrt(2)*s
    x,y,z=z-a,z-b,z-c
    return [(a,b,z),(a,c,y),(b,c,x),(a,y,z),(b,x,z),(c,x,y),(x,y,z)]
def atoms(v,n=0):
    if n==0:return np.array(pair(*v))
    return np.concatenate([atoms(w,n-1) for w in child(*v)])
def costs(a,b,n=0):
    u=np.array([atoms(v,n) for v in a]);v=np.array([atoms(w,n) for w in b])
    c=np.maximum(1,np.max(v[None,:,:]/u[:,None,:],axis=-1))**2
    return c
def solve(av,bv,c,maxk=40,dual=False):
    n,m=c.shape
    if maxk<max(n,m):
        i=np.repeat(np.arange(n),min(maxk,m))
        j=np.argsort(c,axis=1)[:,:maxk].ravel()
        ii=np.argsort(c,axis=0)[:maxk,:].T.ravel()
        jj=np.repeat(np.arange(m),min(maxk,n))
        idx=np.unique(np.r_[i*m+j,ii*m+jj]);i,j=idx//m, idx%m
    else:
        i=np.repeat(np.arange(n),m);j=np.tile(np.arange(m),n)
    k=len(i);ids=np.arange(k)
    A=sp.coo_matrix((np.r_[-np.ones(k),c[i,j],-np.array(bv)],(np.r_[i,j+n,np.arange(n,n+m)],np.r_[ids,ids,np.repeat(k,m)])),shape=(n+m,k+1))
    ans=so.linprog(np.r_[np.zeros(k),1],A_ub=A,b_ub=np.r_[-np.array(av),np.zeros(m)],method='highs',options={'threads':1})
    if dual:return ans,i,j
    return ans.fun
def trial(g,K,n=0,k=40):
    a,b,c=np.array(g)/bend(*g)
    G=expand([(a,b,c)],K)
    A=expand(octa(a,b,c),K)
    C=costs(G,A,n)
    return (len(G),len(A),sum(G.values()),sum(A.values()),solve(list(G.values()),list(A.values()),C,k))
if __name__=='__main__':
    import warnings;warnings.filterwarnings('ignore')
    for g in [(1,1,1),(0,1,1),(.2,.6,1),(0,.01,1)]:
        for K in [2,3,5,7,10,15,20,30,40,50]:
            print(g,K,trial(g,K),flush=True)
