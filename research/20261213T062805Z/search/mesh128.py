import sys
sys.path.insert(0,'../balance')
from finite import *
from time import monotonic
def mesh(L,U,B=128,f=17,n=56,S=(2,3,4,5,6,7,8,9,10,12,14,16,20,25),exps=(-3,.5,1,2),m=11,q2=True,poly=1):
    S=np.array(S)
    sidx=4+poly;idx=sidx+len(exps);base=idx+len(S)
    T=monotonic()
    def coeff(q,t):
        # q rows are curvature. t=0 pure, t=1 edge, t=2 anchor 
        w=s(*q);h=1/w
        alpha=np.arctan(q*h)
        e=np.divide(alpha,q,out=np.broadcast_to(h,q.shape).copy(),where=q>0)
        A=np.sum(np.divide(h-e,q,out=np.zeros_like(e),where=q>0),axis=0)/pi
        al=alpha/pi
        y=np.zeros((w.size,base+4))
        y[:,0]=A+.5-value(*q)
        y[:,1]=A+np.sum(al[t:]/q[t:]**2,axis=0)
        if t:
            y[:,2]=np.sum(e[:t]*(q[:t]==0),axis=0)
            for j in range(poly+1):
                y[:,3+j]=np.sum(e[:t]*(q[:t]>0)*q[:t]**j,axis=0)
        beta=np.full((3-t,1),1/3 if t==2 else 1/4)
        if t==0:beta[-1]=0
        for i,r in enumerate(exps):
            tt=1/q[t:]
            g=(-tt**r if r<0 else tt**r)
            y[:,sidx+i]=np.sum((al[t:]-beta)*g,axis=0)
        for j,u in enumerate(S):
            F=al[t:]*np.maximum(0,u*u-1/q[t:]**2)
            y[:,idx+j]=A+.5*u*u-value(*q,t=u)-np.sum(F,axis=0)
        if t==0:y[:,base]=1
        return y
    # root second upper
    Q=U*U*(1+(1+np.sqrt(U/B))**-4)
    x=np.geomspace(1.,U,n)
    x=np.unique(np.r_[x,S[S<U],np.arange(12,29,2)[np.arange(12,29,2)<U]])
    n=len(x)
    x=x[None,:]
    valid=(x*x+x.T*x.T<=Q+1e-10) if q2 else np.ones((n,n))
    R=1/x[0]
    ma=(np.sqrt(B/L)-1)**2
    xyz=np.where(np.triu(np.ones((n,n),bool))[:,:,None]&np.triu(valid)[None,:,:])
    rows=[coeff(R[np.array(xyz)],0)]
    samples=np.unique(np.r_[np.linspace(1,U,177),x.ravel(),np.sqrt(Q/2)])
    i,j=np.where(np.triu(np.add.outer(samples**2,samples**2)<=Q+1e-10))
    extra=samples[samples<=np.sqrt(Q/2)+1e-10]
    RR=1/np.r_[samples[i],extra]
    SS=1/np.r_[samples[j],np.minimum(U,np.sqrt(Q-extra**2))]
    for k in np.r_[0,np.geomspace(1/B,ma/B,f)]:
        rows.append(coeff(np.array([k+RR*0,RR,SS]),1))
    for kind in range(3):
        # 0 wall A, finite B, third finite. 1 finite finite wall. 2 all finite
        a,b=(np.geomspace(L,U,f),np.geomspace(1,ma,f))
        A=np.tile(a,f);B0=np.repeat(b,f)
        C=(np.sqrt(B/A)-np.sqrt(B0))**2
        if kind==0: I,J=0*B0,B0
        elif kind==1:I,J=B0,C
        else:
            # (sqrt((a+1)(b+1))+ sqrt((a+1)(c+1)))? solve 1+B0+J+2sqrt(B0*J+J+B0)=B/A
            mx=(np.sqrt((1+B0))+0)
            hi=np.maximum(1.e-10,((np.sqrt((B0+1)*B/A+B0)-(1+B0))**2-B0)/(B0+1))
            C=hi
            AA=A;BB=B0
            A=np.tile(AA,f);B0=np.tile(BB,f);C=np.tile(C,f)
            I=B0;J=np.geomspace(BB,hi,f).ravel()
        mask=(C>=1-1e-9)&(B0<=ma+1e-9)&(B0<B/A)
        if kind>0:mask&=J>=I-1e-9
        if kind==2:mask&=d(I,J,1+0*I)*A<=B+1e-9
        if not np.any(mask):continue
        UU=A[mask]
        z=np.minimum(UU[None,:],x.T)
        a,b,v=np.broadcast_arrays(I[mask],J[mask],z)
        X=coeff(np.array([a.ravel()/B,b.ravel()/B,1/v.ravel()]),2).reshape(n,-1,base+4)
        C=X-X[-1:]
        C[:,:,base+kind+1]=-1
        rows.append(C.reshape(-1,base+4))
    rows.append(np.array([[0]*base+[-(m-2),2,1,0],[0]*base+[-(m-2),0,0,3]]))
    massrow=np.array([[.99]+[0]*(idx-1)+[1]*len(S)+[0]*4])
    rows.append(massrow)
    M=np.vstack(rows)
    margin=np.maximum(1,np.abs(M[:,0])*.08)
    margin[M[:,base]>0]=.6
    margin[M[:,base+1:].sum(1)<0]*=4
    margin[M[:,base+1:].sum(1)>0]=0
    margin[M[:,base]<0]=2
    margin[-1]=0
    bounds=[(None,None)]*(sidx-1)+[(0,None)]*(M.shape[1]-sidx)+[(None,None)]
    idx0=np.r_[np.arange(0,len(M)-3,97),np.arange(len(M)-3,len(M))]
    for _ in range(100):
        res=linprog(np.r_[np.zeros(M.shape[1]-1),-1],A_ub=np.column_stack([M[idx0,1:],margin[idx0]]),b_ub=M[idx0,0],bounds=bounds,method='highs')
        if not res.success:
            print('fail',L,U,res.message)
            return
        dif=M[:,1:]@res.x[:-1]+margin*res.x[-1]-M[:,0]
        i=np.where(dif>2e-7)[0]
        if not i.size:break
        idx0=np.r_[idx0,i[np.argsort(dif[i])[-300:]]]
    if not res.success: print('fail',L,U,res.message);return
    x=res.x
    print('L,U',L,U,'marg %.6g'%x[-1],'Q',round(Q,2),'ma',round(ma,4),'dt',round(monotonic()-T,2),flush=True)
    print('g',np.round(x[:idx-1],6),'a',np.round(x[base-1:base+3],6),'mix',[(u,round(float(a),7))for u,a in zip(S,x[idx-1:]) if a>1e-8],flush=True)
    rec=[L,U,math.ceil(10000*ma)+1]+[round(v*1e8) for v in x[:-1]]
    print('record',*rec,flush=True)
    return x
if __name__=='__main__':
    for U in [24,20,16]:
        mesh(max(1,U-4),U)
