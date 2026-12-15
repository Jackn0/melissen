import ctypes
from itertools import combinations_with_replacement
from scipy.optimize import linprog
import numpy as np
from math import sqrt,pi
prof=ctypes.CDLL('./scale_native.so').profile
prof.argtypes=[ctypes.c_int,ctypes.c_int,*[np.ctypeslib.ndpointer(np.float64, flags='C_CONTIGUOUS')]*3]
prof.restype=None
def G(x,y,z,t):
    wall=z==0
    abc=np.array([1/x,1/y,np.divide(1,z,out=np.zeros_like(z),where=(z>0))]).T.copy()
    s=np.sqrt((abc*np.roll(abc,1,axis=1)).sum(axis=1))
    h=1/s
    A=np.arctan(abc*h[:,None])/pi
    r=np.array([x,y,z]).T
    S=h*r.sum(axis=1)
    gap=S/pi-(r*r*A).sum(axis=1)
    H=np.zeros((len(x),3,len(t)+1))
    prof(len(x),len(t),abc,t,H)
    F=np.cumsum(H[:,:,::-1],axis=2)[:,:,::-1][:,:,1:]
    U=gap[:,None]+.5*t*t-F[:,0]+F[:,1]*t*t
    # corrected for disks below t
    for j in range(3):
        U-=np.maximum(0,t*t-r[:,j:j+1]**2)*A[:,j:j+1]
    return U,A,S,h
def data(R,n=25,nk=90,minT=1,add=True):
    M=R-1+.25/R
    r=np.geomspace(1,M,n-1)
    if add:r=np.unique(np.r_[r,2.3,6.9,R/4,R/9,R/16,R*.47,R*.52,R*.532,R*.535, R*.6,R*.7,R*.8,R*.9,R*.95])
    r=np.unique(np.r_[r,R]);n=len(r)
    t=np.unique(np.r_[1,np.geomspace(minT,R*.26,nk),R/4,R/9,R/12,R/16,5,6,7,8,9,10,12,15,20,25,30,40,50,70])
    t=t[t<R]
    pair=np.array(list(combinations_with_replacement(range(n),2)))[:-1]
    trip=np.array(list(combinations_with_replacement(range(n),3)))
    x,y,z=r[trip].T
    trip=trip[(y<R)&(4*x*y*z*R<=(R*(z+y)-z*y)**2+1e-7)]
    idx=np.concatenate([np.column_stack([pair,-np.ones(len(pair),int)]),trip])
    x,y,z=np.r_[r,0][idx].T
    j=np.array([R],float)
    b=G(j,j,j*0,t)[0][0]
    u,A,S,h=G(x,y,z,t)
    c=np.zeros((len(x),n+1))
    for i in range(3):c[np.arange(len(x)),idx[:,i]]+=A[:,i]-(.25 if i!=2 else 0)
    return (R,r,t,x,y,z,b,u,c[:,:n],S,h)
def fit(data,nu=.2,mon=True,support=1,special=False):
    R,r,t,x,y,z,b,u,c,S,h=data
    k=np.where(t==1.)[0][0]
    ids=np.where(t>1)[0] if support==1 else np.where(t!=1.)[0]
    # G_1 >= gamma G_s + L(r) * c + K S + wall B h
    # B=(b_1-sum gamma b_s)/R-2KR
    h=h*(z==0)
    raw=u-np.outer(h/R,b)
    w=raw[:,ids]/t[ids]
    C=np.cumsum(c[:,::-1],axis=1)[:,::-1][:,1:] if mon else c[:,1:]
    if special:
        C=np.column_stack([c@np.sqrt(r), c@r, c@(r**.25), -c@(r**(-3.))])
    M=np.column_stack([w,C,S/R-2*h,x**nu*(1.-(z==0)*(x+y)/(2*R))])
    y0=raw[:,k]
    g=np.r_[t[ids]**(-.36),np.zeros(M.shape[1]-len(ids))]
    J=np.r_[t[ids]**(-1.),np.zeros(M.shape[1]-len(ids))]
    J[:len(ids)]*=(t[ids]>1)
    M=np.vstack([M,g,J]);y0=np.r_[y0,.99999,.99999]
    # scaling to improve conditioning
    weights=np.maximum(1, np.max(abs(M),axis=1)/1e3)
    M/=weights[:,None];y0/=weights
    bounds=[(0,None)]*len(ids)+([(0,None)] if mon else [(None,None)])*C.shape[1]+[(None,None)]*2
    # Cutting planes
    pick=np.r_[np.arange(len(M)-2)[::max(1,len(M)//2500)],np.arange(len(M)-2,len(M))]
    for it in range(100):
        res=linprog(np.r_[np.zeros(M.shape[1]-1),-1],A_ub=M[pick],b_ub=y0[pick],bounds=bounds,method='highs')
        if not res.success:
            print('bad',R,res.message);return
        v=M@res.x-y0
        if v.max()<1.e-6:break
        pick=np.r_[pick,np.argsort(v)[-min(300,np.sum(v>1.e-6)):]]
    K,slack=res.x[-2:]
    gamma=res.x[:len(ids)]/t[ids]
    B=(b[k]-b[ids]@gamma)/R-2*K
    dem=cov=lambda v:round(float(v),6)
    print('R',R,'ng',len(ids),'n',len(r),'tasks',len(M),'iter',it,'K',dem(K),'B',dem(B),'slack',dem(slack),'mass',dem(gamma.sum()),'atoms',sum(gamma>1e-8),flush=True)
    print('top',[(round(float(t[ids[i]]),2),dem(gamma[i]),dem(gamma[i]*t[ids[i]])) for i in np.argsort(-gamma*t[ids])[:12] if gamma[i]>1.e-8],flush=True)
    print('tight',[(tuple(round(float(v),2) for v in [x[i],y[i],z[i]]),dem(-d/weights[i])) for i,d in sorted(zip(pick,res.ineqlin.marginals),key=lambda w:w[1]/weights[w[0]])[:15] if i<len(x)],flush=True)
    if not special:print('lambda',np.round(np.r_[0,np.cumsum(res.x[len(ids):-2])]/r**.5,3),flush=True)
    return res
if __name__=='__main__':
    import sys
    for R in map(int,sys.argv[1:]):
        d=data(R,n=23,nk=100)
        fit(d,special=True)
        fit(d)
