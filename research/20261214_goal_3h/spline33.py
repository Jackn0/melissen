"""LP guesses for the T face certificate. Accepted rows are checked by dyadic subdivision."""
from pathlib import Path
import sys
root=Path(__file__).resolve().parents[1]/'20261213T062805Z'
sys.path[:0]=[str(root/'apex'),str(root/'balance')]
from eighth import angular,geom,pi,np,linprog
breaks=np.arange(1.,9.1,.5)
def hats(x):
    return np.maximum(0.,1-np.abs(x[...,None]-breaks)*2.)
def design(U,L,m=10,n=41):
    cols=5+len(breaks)
    constraints=[]
    xx=np.unique(np.r_[np.linspace(1,U,n),breaks[breaks<U],np.geomspace(1.,U,n)])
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
        lam=np.zeros((len(H),len(breaks)))
        for r,al,be in zip(radii,a,beta):
            lam+=hats(r)*(al-be)[:,None]
        M=np.empty((len(H),cols+1))
        M[:,0]=H
        M[:,1]=A+np.sum(a*radii**2,axis=0)
        M[:,2]=e[0] if wall else 0
        M[:,3]=int(not wall)
        M[:,4]=-int(wall)
        M[:,5]=0
        M[:,6:]=lam
        constraints.append(M)
    for R in np.linspace(L,U,6):
        qR=R**(-1/np.arange(1,30))
        h=np.r_[1e-6,.0001,.001,np.linspace(.005,.5,130),np.linspace(.5,1.2,30),np.geomspace(1.2,1000,12),(1-qR)/(2*np.sqrt(qR))]
        M0=angular(R,h[:,None],np.linspace(0,1,32)[None,:],False)[0]
        M=np.zeros((len(M0),cols+1))
        M[:,:3]=M0[:,:3];M[:,5]=-1
        constraints.append(M)
    M=np.vstack(constraints)
    # e>=b, e>=-j, J>=-T; (m-2)b-mj>=3T and >=2T+.25lambda(U)
    k=len(breaks)
    Lm=np.zeros((k+1,cols+1))
    Lm[:2,3:6]=[[-(m-2),m,3],[-(m-2),m,2]]
    Lm[1,6:]=.25*hats(np.array(U))
    for i in range(k-1):
        Lm[i+2,6+i]=1;Lm[i+2,7+i]=-1
    margin=np.where(M[:,5]<0,4.,np.where(M[:,4]<0,1.,.6))
    A=np.c_[M[:,1:],margin]
    D=np.c_[Lm[:,1:],np.zeros(len(Lm))]
    D[:2,-1]=2
    sel=np.arange(0,len(M),71)
    for _ in range(80):
        out=linprog(np.r_[np.zeros(cols),-1],A_ub=np.vstack([A[sel],D]),b_ub=np.r_[M[sel,0],Lm[:,0]],bounds=[(None,None)]*2+[(0,None)]*3+[(0,0)]+[(0,None)]*(k-1)+[(None,None)],method='highs')
        if not out.success: raise ValueError(out.message)
        err=np.sum(A*out.x,axis=1)-M[:,0]
        if err.max()<1e-6:break
        sel=np.r_[sel,err.argsort()[-60:]]
    print('row',round(L*4),round(U*4),*(round(v*10**6) for v in out.x),flush=True)
if __name__=='__main__':
    for i in (36,35,34,33):
        design(i/4,(i-1)/4)

