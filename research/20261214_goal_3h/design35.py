"""Produce possible dual values only. Correctness follows from apex33.cpp."""
from pathlib import Path
import sys
r=Path(__file__).resolve().parents[1]/'20261213T062805Z'
sys.path[:0]=[str(r/'apex'),str(r/'balance')]
from eighth import matrix,pi,np,linprog
def trial(lo,hi,T,m=10):
    M=np.vstack([matrix(R,n=52,hw=190,ns=36,doT=T,doW=not T,mT=m,mW=m) for R in np.linspace(lo,hi,5)])
    x=np.linspace(4,hi,45)
    # Derivative at the right end of a zero-angle main chain (R or qR at h=0).
    line=np.zeros((2,M.shape[1]))
    for j,R in enumerate([lo,hi]):
        line[j,:3]=[-R*(2/pi-9/16)-1.5/R-.0001,-2*R/pi,-1]
    M=np.vstack([M,line])
    M[M[:,6]<0,6]+=extra; M[M[:,6]<0,7]-=extra
    k=np.where(M[:,6]<0,2.,np.where((M[:,8:]<0).any(axis=1),4.,np.where(M[:,6]>0,.6,1.)))
    k[-2:]=0
    b=np.zeros(len(M))
    # Prevent small-angle cancellation near a=R.
    b[(M[:,8:]<0).any(axis=1)]=.008
    A=np.c_[M[:,1:],k]
    pick=np.r_[np.arange(0,len(M),103), np.arange(len(M)-3,len(M))]
    for _ in range(80):
        o=linprog(np.r_[np.zeros(10),-1],A_ub=A[pick],b_ub=M[pick,0]-b[pick],bounds=[(None,None)]*3+[(0,None)]*7+[(None,None)],method='highs')
        if not o.success:raise RuntimeError(o.message)
        d=(A*o.x).sum(axis=1)-M[:,0]+b
        if max(d)<1.e-6:break
        pick=np.r_[pick,d.argsort()[-100:]]
    print(('T' if T else 'W'),lo,hi,*(round(v*10**6) for v in o.x),flush=True)
for m in range(10,19):
    for extra in range(4):
        print('tested',m,extra,end=' ')
        trial(8.9375,9.,True,m=m)
