"""Search for certificates with constant coefficients. Diagnostic only."""
from charge import *
# columns H, K,P,p_e,u,v, b,d, L_T(h), L_W(h), L_e
def angular(R,h,rs,W):
    c=.5-np.arctan(h)/pi
    q=(1/(np.hypot(1,h)+h))**2
    g=q/(1+np.sqrt(q))**2
    r0=q*R if W else R+h*0
    r=1+rs*(r0-1)
    def V(a,x):
        n=np.maximum(0,1+np.floor(np.log(a*x)/(-np.log(q))))
        return a*a*x*x*(-np.expm1(n*2*np.log(q)))/(1-q*q)-n
    def F(r):
        return V(q,r)+2*V(g,r)
    E=(r*r-r0*r0)*(1/(pi*h)-c)-F(r)+F(r0)
    B=np.zeros((r.size,11))
    B[:,0]=E.ravel();B[:,1]=((r*r-r0*r0)/(pi*h)).ravel();B[:,2]=((r-r0)/h).ravel()
    B[:,9 if W else 8]=-1
    if W:
        def end(r):
            q=np.array([r*0,r*0+1/R,1/r])
            a,e,A,H=geom(q)
            E=np.zeros((r.size,11))
            E[:,0]=H.ravel()
            E[:,1]=(A+a[2]*r*r).ravel()
            E[:,2]=e[0].ravel()
            E[:,3]=e[1].ravel()
            E[:,4]=((a[2]-(1-c)/2)*np.sqrt(r)).ravel()
            E[:,5]=((a[2]-(1-c)/2)*r*r).ravel()
            return E
        C=end(r)-end(np.broadcast_to(r0,r.shape))
        C[:,10]=-1
        return B,C
    return (B,)

def matrix(R,n=16,hw=100,ns=25,doT=True,doW=True,mT=10,mW=10):
    invs=1/np.geomspace(1.,R,n)
    rr=1/invs
    x,y,z=np.array(np.where(np.triu(np.ones((n,n),bool))[:,:,None]&np.triu(np.ones((n,n),bool))[None,:,:]))
    A=coeff(invs[np.array([x,y,z])],2)
    rows=[A[:,[0,1,2,3,5,6,7,8,9,9,9]]]
    x,y=np.array(np.where(np.triu(np.ones((n,n),bool))))
    for a in ([0,1/R] if doW else [0]):
        B=coeff(np.array([x*0+a,invs[x],invs[y]]),1)[:,[0,1,2,3,5,6,7,8,9,9,9]]
        B[:,7]=-1
        rows.append(B)
    # normalized sampling, include h ->0.
    qs=np.arange(1,9)
    hh=np.r_[1e-5,.001,np.linspace(.005,.5,hw),np.linspace(.5,1.2,hw//4),np.geomspace(1.2,100,hw//10)]
    # all q^j and beta*q^j angular thresholds for T
    def qhh(u):
        x=u**.5
        return (1-x*x)/(2*x)
    hh=np.r_[hh,qhh(R**(-1/qs)),qhh(1/(np.sqrt(R)-1)**2)]
    rs=np.linspace(0,1,ns)[None,:]
    if doT:
        rows.extend(angular(R,hh[:,None],rs,False))
        rows.append(np.array([[0.,0,0,0,(np.sqrt(R)-1)*.25,(R*R-1)*.25,-(mT-2),mT,2,0,0]]))
    if doW:
        rows.extend(angular(R,hh[hh<.81][:,None],rs,True))
        rows.append(np.array([[0.,0,0,0,0.,0.,-(mW-2),mW,0,1,2]]))
    return np.vstack(rows)

def design(lo,hi,nR=6,spec=True,**kw):
    M=np.vstack([matrix(R,**kw) for R in np.linspace(lo,hi,nR)])
    bnd=[(None,None)]*3+[(0,None)]*7+[(None,None)]
    k=np.maximum(.2,np.abs(M[:,0]))
    k[M[:,6]<0]=0
    k[(M[:,8:11]<0).any(axis=1)]=4
    if spec:k=np.minimum(1000,k)
    result=linprog(np.r_[np.zeros(10),-1],A_ub=np.column_stack([M[:,1:],k]),b_ub=M[:,0],bounds=bnd,method='highs')
    print(lo,hi,'bad' if not result.success else np.round(result.x,6),flush=True)
    if result.success:return result.x
if __name__=='__main__':
    for lo,hi in [(5.,5.5),(5.5,6.),(5.,5.25),(5.25,5.5),(5.5,5.75),(5.75,6.)]:
        for T,W in [(True,False),(False,True),(True,True)]:
            design(lo,hi,3,doT=T,doW=W,n=16,hw=70)
