import sys
sys.path.insert(0,'../balance')
from third import *
def anchors(R,lo=1,n=150,m=80):
    hs=np.tan(np.linspace(.002,pi/2-.001,n))
    ret=[]
    for h in hs:
        c=.5-np.arctan(h)/pi
        q=(np.hypot(1,h)-h)**2
        # enumerate principal and L orbits
        k=1/R
        a,b=1,1/q
        qn=int(np.log(k)/np.log(q))
        C=np.r_[q**np.arange(1,qn+1)]
        stack=[(0.,1.,1/q)]
        L=[]
        while stack:
            u,v,w=stack.pop()
            f=d(u,v,w)
            if f>=R:continue
            L.extend([1/f,1/f])
            stack.extend([(u,v,f),(u,w,f),(v,w,f)])
        if len(L):
            C=np.r_[C,(np.asarray(L)[:,None]*q**np.arange(qn+1)[None,:]).ravel()]
        C=np.sort(np.unique(C,return_counts=True)[0]) if False else np.sort(C[C>=k])
        sums=np.r_[np.cumsum(C[::-1]**2)[::-1],0]
        r=np.geomspace(lo,R,m)
        a=np.searchsorted(C,1/r)
        V=r**2*sums[a]-len(C)+a
        # H(W(r))-H(W(R))
        E=(r**2-R*R)*(1/(pi*h)-c)-V+V[-1]
        B=np.zeros((len(r),11))
        B[:,0]=E;B[:,1]=(r**2-R*R)/(pi*h);B[:,2]=(r-R)/h
        B[:,5]=(np.sqrt(r)-np.sqrt(R))*(c-c)
        B[:,6]=(r*r-R*R)*(c-c)
        B[:,8]=-1
        ret.append(B)
    return np.vstack(ret)
def attempt(R,n=30,m=11,mx=0,force=True,gap=False,cap=False,adj=False,track=False,aa=None):
    invs=1/np.geomspace(1.,R,n)
    rr=1/invs
    x,y,z=np.array(np.where(np.triu(np.ones((n,n),bool))[:,:,None]&np.triu(np.ones((n,n),bool))[None,:,:]))
    valid=(rr[y]<=R-mx+1e-7) if mx>0 else np.ones(len(x),bool)
    if cap:
        a,b,c=rr[z],rr[y],rr[x]
        valid&=(4*a*b*c*R<=(R*(a+b)-a*b)**2+1e-7)
    rows=[coeff(invs[np.array([x,y,z])[:,valid]],2)]
    x,y=np.array(np.where(np.triu((rr[:,None]<=R-mx+1e-7)&(rr[None,:]>0))))
    WA=coeff(np.array([x*0,invs[x],invs[y]]),1);WA[:,9]=-1;rows.append(WA)
    if aa is None:aa=anchors(R)
    rows.append(aa)
    rows.append(np.array([[0]*5+[(np.sqrt(R)-1)/4,(R*R-1)/4,-(m-2),3,m,0]]))
    M=np.vstack(rows)[:,[0,1,2,5,6,7,8,9]]
    bnd=[(None,None)]*2+[(0,None)]*5+[(None,None)]
    K=np.maximum(.1,np.abs(M[:,0]))
    K[-1]=0
    K[M[:,6]<0]=min(R,5)
    result=linprog(np.r_[np.zeros(7),-1],A_ub=np.column_stack([M[:,1:],K]),b_ub=M[:,0],bounds=bnd,method='highs')
    if track or not result.success:print('R,m',R,m,'cap',cap,'mx',mx,None if not result.success else np.round(result.x,5),flush=True)
    if result.success:return result.x
if __name__=='__main__':
    for R in [4,5,6,7,8,9,9,10,12,14,16,20,24,32,48,64]:
        A=anchors(R)
        for mx in [0,.75]:
            attempt(R,mx=mx,track=True,aa=A)
