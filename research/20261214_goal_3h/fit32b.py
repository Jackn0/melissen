"""Exploratory LP only. The independently checked data are the integer rows of mix32.cpp."""
import numpy as np
import sys
from scipy.optimize import linprog
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'20261213T062805Z/balance'))
from finite import value

def bends(K):
    out=[]
    def step(a,b,c,s):
        d=a+b+c+2*s
        if d>K:return
        out.append(d)
        for x,y in ((a,b),(a,c),(b,c)):
            step(x,y,d,x+y+s)
    step(0,1,1,1)
    return sorted(out)

def optimize(R):
    q=[1.]+[R/j for j in (4,9,12,16,24,25,28)]
    B=[(2/np.pi-.5)*R*R+t*t/2-value(0,1/R,1/R,t) for t in q]
    M=R-1+.25/R
    def rows(rs):
        h=np.sqrt(rs[0]*rs[1]) if len(rs)==2 else np.sqrt(np.prod(rs,axis=0)/sum(rs))
        ang=np.arctan(h/rs)/np.pi
        beta=np.ones_like(rs)*.25
        if len(rs)==3:beta[0]=0
        area=h*sum(rs)/np.pi-np.sum(rs**2*ang,axis=0)
        ratio=h*sum(rs)/(2*R)
        co=[area+t*t/2-value(1/rs[0],1/rs[1],0 if len(rs)==2 else 1/rs[2],t)
            -ratio*B[j]/R-np.sum(ang*np.maximum(0.,t*t-rs*rs),axis=0) for j,t in enumerate(q)]
        for f in (-rs**(-3),rs**.25,rs**.5,rs):co.append(np.sum((ang-beta)*f,axis=0))
        co.append((h if len(rs)==2 else 0)-ratio)
        return np.asarray(co).T
    x=np.unique(np.r_[np.geomspace(1,M,55),np.linspace(1,M,35),R/4,R/9,M,R])
    i,j=np.triu_indices(len(x))
    a=x[j];b=x[i]
    mask=b<R
    a=a[mask];b=b[mask]
    w=rows(np.array([a,b]))
    c0=np.minimum(b,(R*(a+b)-a*b)**2/(4*a*b*R))
    c=np.minimum(c0,x[:,None])
    aa,bb,cc=np.broadcast_arrays(a,b,c)
    z=c>=1
    xyz=rows(np.array([aa[z],bb[z],cc[z]]))
    U=np.vstack((w,xyz))
    A=np.c_[U[:,1:],np.ones(len(U))]
    b=U[:,0]
    sel=np.r_[np.arange(len(w)),np.arange(len(w),len(U),101)]
    for _ in range(15):
        o=linprog([0]*(A.shape[1]-1)+[-1],A_ub=A[sel],b_ub=b[sel],bounds=[(0,None)]*(A.shape[1]-2)+[(None,None)]*2,method='highs')
        d=np.sum(A*o.x,axis=1)-b
        if max(d)<1e-7:break
        sel=np.r_[sel,d.argsort()[-60:]]
    row=[R]+[round(float(v)*10**8) for v in o.x[:-1]]
    assert float(max(d))<1e-6;print('row',*row,'margin',round(o.x[-1],8),flush=True)
if __name__=='__main__':
    for R in sorted(({144,160}|set(bends(160)))-set(bends(128))):
        optimize(R)

