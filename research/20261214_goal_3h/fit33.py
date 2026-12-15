"""Search for positive threshold mixtures for T. No floating point acceptance."""
from pathlib import Path
import sys
root=Path(__file__).resolve().parents[1]/'20261213T062805Z'
sys.path[:0]=[str(root/'apex'),str(root/'balance')]
from eighth import angular,geom,pi,np,linprog
from finite import value
S=[2.25,3.,4.,5.,6.,7.,8.]
def design(U,L,m=10,n=35,atoms=S):
    rows=[]
    xx=np.unique(np.r_[np.linspace(1,U,n),atoms,np.geomspace(1.,U,n),L])
    n=len(xx)
    x,y,z=np.where(np.triu(np.ones((n,n),bool))[:,:,None]&np.triu(np.ones((n,n),bool))[None,:,:])
    for wall in (False,True):
        if wall:
            y,z=np.triu_indices(n)
            radii=xx[np.array([y,z])]
            q=np.vstack((y*0.,1/radii))
        else:
            radii=xx[np.array([x,y,z])]
            q=1/radii
        alpha,e,A,H=geom(q)
        a=alpha[int(wall):]
        beta=np.full_like(a,.25)
        if not wall:beta[-1]=0
        M=np.zeros((len(H),8+len(atoms)))
        M[:,0]=H
        M[:,1]=A+np.sum(a*radii**2,axis=0)
        M[:,2]=e[0] if wall else 0
        M[:,3]=((a-beta)*np.sqrt(radii)).sum(axis=0)
        M[:,4]=((a-beta)*radii**2).sum(axis=0)
        M[:,5]=int(not wall)
        M[:,6]=-int(wall)
        for i,t in enumerate(atoms):
            M[:,8+i]=A+t*t/2-value(*q,t=t)-np.sum(a*np.maximum(t*t-radii**2,0),axis=0)
        rows.append(M)
    for R in np.linspace(L,U,6):
        qR=R**(-1/np.arange(1,30))
        h=np.r_[1e-6,.0001,.001,np.linspace(.004,.5,120),np.linspace(.5,1.2,32),np.geomspace(1.2,500,19),(1-qR)/(2*np.sqrt(qR)),(1-1/(R**.5-1)**2)*(R**.5-1)*.5][:,None]
        tt=np.linspace(0,1,38)[None,:]
        M0=angular(R,h,tt,False)[0]
        M=np.zeros((len(M0),8+len(atoms)))
        M[:,:3]=M0[:,:3];M[:,7]=-1
        a=1+tt*(R-1)
        c=.5-np.arctan(h)/pi
        q=(1/(np.hypot(1,h)+h))**2
        for i,t in enumerate(atoms):
            def V(r):
                k=np.maximum(0,np.floor(np.log(r/t)/-np.log(q)))
                return ((r*q)**2*(-np.expm1(k*2*np.log(q)))/(1-q*q)-k*t*t)
            E=(a*a-R*R)*(1/(pi*h)-c)+V(R)-V(a)-c*np.maximum(0,t*t-a*a)
            M[:,8+i]=E.ravel()
        rows.append(M)
    M=np.vstack(rows)
    D=np.zeros((3,M.shape[1]))
    D[0,4:7]=[-(m-2),m,3]
    D[1,2:7]=[(U**.5-1)*.25,(U*U-1)*.25,-(m-2),m,2]
    D[2,7:-1]=1
    D[:2,-1]=2
    margin=np.where(M[:,7]<0,4.,np.where(M[:,6]<0,1.,.6))
    A=np.c_[M[:,1:],margin]
    sel=np.arange(0,len(M),71)
    for _ in range(80):
        out=linprog(np.r_[np.zeros(M.shape[1]-1),-1],A_ub=np.vstack([A[sel],D]),b_ub=np.r_[M[sel,0],[0,0,.9]],bounds=[(None,None)]*2+[(0,None)]*(M.shape[1]-3)+[(None,None)],method='highs')
        if not out.success: raise ValueError(out.message)
        err=np.sum(A*out.x,axis=1)-M[:,0]
        if err.max()<1e-6:break
        sel=np.r_[sel,err.argsort()[-60:]]
    print('row',round(L*4),round(U*4),*(round(v*10**6) for v in out.x),flush=True)
if __name__=='__main__':
    for i in (36,35,34,33):
        design(i/4,(i-1)/4)

