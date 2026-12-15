"""Produce possible dual values only. Correctness follows from apex33.cpp."""
from pathlib import Path
import sys
r=Path(__file__).resolve().parents[1]/'20261213T062805Z'
sys.path[:0]=[str(r/'apex'),str(r/'balance')]
from eighth import matrix,pi,np,linprog,coeff
def coupled(R, n):
    r=1/np.unique(np.r_[np.linspace(1.,R,n),np.geomspace(1.,R,n)])
    n=len(r)
    x,y,z=np.array(np.where(np.triu(np.ones((n,n),bool))[:,:,None]&np.triu(np.ones((n,n),bool))[None,:,:]))
    U=coeff(r[np.array([x,y,z])],2)[:,[0,1,2,3,5,6,7,8,9,9,9]]
    W=[]
    for i,j in ((x,y),(y,z),(x,z)):
        B=coeff(np.array([r[i]*0,r[i],r[j]]),1)[:,[0,1,2,3,5,6,7,8,9,9,9]]
        B[:,7]=-1
        W.append(B)
    return np.vstack([U,U+W[0],U+W[1],U+W[2],U+W[0]+W[1],U+W[0]+W[2],U+W[1]+W[2]])

def trial(lo,hi,T,m=10):
    M=np.vstack([matrix(R,n=4,hw=190,ns=36,doT=T,doW=not T,mT=m,mW=m) for R in np.linspace(lo,hi,5)])
    M=np.vstack((M[(M[:,6]<0)|(M[:,8]<0)],coupled(hi,26)))
    # Derivative at the right end of a zero-angle main chain (R or qR at h=0).
    line=np.zeros((2,M.shape[1]))
    for j,R in enumerate([lo,hi]):
        line[j,:3]=[-R*(2/pi-9/16)-1.5/R-.0001,-2*R/pi,-1]
    M=np.vstack([M,line])
    k=np.where(M[:,6]<0,2.,np.where((M[:,8:]<0).any(axis=1),4.,np.where(M[:,6]>0,.6,1.)))
    k[-2:]=0
    b=np.zeros(len(M))
    # Prevent small-angle cancellation near a=R.
    b[(M[:,8:]<0).any(axis=1)]=.008
    A=np.c_[M[:,1:],k]
    pick=np.r_[np.arange(0,len(M),103), np.arange(len(M)-3,len(M)),np.where(M[:,6]<0)[0]]
    for _ in range(80):
        o=linprog(np.r_[np.zeros(10),-1],A_ub=A[pick],b_ub=M[pick,0]-b[pick],bounds=[(None,None)]*3+[(0,None)]*7+[(None,None)],method='highs')
        if not o.success:raise RuntimeError(o.message)
        d=(A*o.x).sum(axis=1)-M[:,0]+b
        if max(d)<1.e-6:break
        pick=np.r_[pick,d.argsort()[-100:]]
    print(('T' if T else 'W'),lo,hi,*(round(v*10**6) for v in o.x),flush=True)
if __name__=='__main__':
    for i in reversed(range(4)):
        trial(8.+i/4,8.+(i+1)/4,True)
