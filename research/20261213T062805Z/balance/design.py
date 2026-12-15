from finite import *
# x=(K, p_wall, p_base, p_slope, u, v, b, l0, l1, l2)
# anchors each pay l_{number-of-walls in L and inside face}
def coeff(q,m):
    al,e,A,H=geom(q)
    y=np.zeros((H.size,11))
    I=2-m
    y[:,0]=H
    y[:,1]=A+np.sum(al[I:]/q[I:]**2,axis=0)
    if I:
        y[:,2]=np.sum(e[:I]*(q[:I]==0),axis=0)
        y[:,3]=np.sum(e[:I]*(q[:I]>0),axis=0)
        y[:,4]=np.sum(e[:I]*q[:I],axis=0)
    if I==2:return y, al[2]
    beta=np.zeros((3-I,1))+.25
    if I==0:beta[-1]=0
    y[:,5]=np.sum((al[I:]-beta)/np.sqrt(q[I:]),axis=0)
    y[:,6]=np.sum((al[I:]-beta)/q[I:]**2,axis=0)
    if not I:y[:,7]=1
    return y

def design(L,U,Q=1e5,f=16,n=24,sep=True,top=99):
    invs=1/np.geomspace(1.,U,n)
    x,y,z=np.array(np.where(np.triu(np.ones((n,n),bool))[:,:,None]&np.triu(np.ones((n,n),bool))[None,:,:]))
    rows=[coeff(invs[np.array([x,y,z])],2)]
    x,y=np.array(np.where(np.triu((1/invs[:,None]**2+1/invs[None,:]**2)<=Q)))
    ma=min((1/np.sqrt(L)-1/8)**2,top/64)
    for K in np.r_[0,np.geomspace(1/64,ma,f)]:
        rows.append(coeff(np.array([K+x*0,invs[x],invs[y]]),1))
    a=np.geomspace(1,64*ma,f)
    ins=np.array(np.where(np.triu(np.ones((f,f),bool))[:,:,None]&np.triu(np.ones((f,f),bool))[None,:,:]))
    shapes=[np.vstack([np.zeros(ins.shape[1]),a[ins[1]],a[ins[2]]])[:,ins[0]==0]/64,a[ins]/64]
    ar=[]
    for it,q in enumerate(shapes):
        R=1/d(*q)
        mask=(R>=L-1e-9)&(R<=U+1e-9)
        if not np.any(mask):continue
        q=q[:,mask]
        R=R[mask]
        al=geom(q)[0]
        for i in range(3):
            I1,I2=(i+1)%3,(i+2)%3
            r=np.linspace(np.ones_like(R),R,n)
            u,v=np.broadcast_arrays(q[I1],r)[0],np.broadcast_arrays(q[I2],r)[0]
            y,B=coeff(np.array([u.ravel(),v.ravel(),1/r.ravel()]),0)
            b=np.broadcast_to(.25+al[i]/2,r.shape)
            y[:,5]=(B-b.ravel())*np.sqrt(r.ravel())
            y[:,6]=(B-b.ravel())*r.ravel()**2
            y=y.reshape(n,-1,11)
            # E_i(r)>=E_i(R)-l_i
            C=y-y[-1:]
            C[:,:,(10 if it else (9 if i==0 else 8))]-=1
            rows.append(C.reshape(-1,11))
    if U>=9.89:
        rows.append(np.array([[0]*7+[-9,0,0,3]]))
    rows.append(np.array([[0]*7+[-9,2,1,0]]))
    M=np.vstack(rows)
    bnd=[(None,None)]*4+[(0,None)]*6+[(None,None)]
    K=np.maximum(.1,np.abs(M[:,0]))
    K[M[:,8:].sum(1)>0]=0
    K[M[:,8:].sum(1)<0]=12
    result=linprog(np.r_[np.zeros(10),-1],A_ub=np.column_stack([M[:,1:],K]),b_ub=M[:,0],bounds=bnd,method='highs')
    print('L,U,Q',L,U,Q,'maxK',round(ma*64,3),None if not result.success else np.round(result.x,7),flush=True)
    if result.success:return result.x
if __name__=='__main__':
    for a,b in [(15,16),(14,16),(13,16),(12,16),(10,14),(8,12),(6,10),(4,8),(3,6),(2,5)]:
        design(a,b,307,16,28,top=20)
