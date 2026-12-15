"""Mixed threshold T certificate exploratory LP, for arbitrary final radius."""
from equal import *
from time import monotonic
from itertools import combinations_with_replacement
def wm(R,S,x,h):
    # return G_s(W,r)-G_s(W,R) for all r=x and s=S
    y=1/(np.hypot(h,1)+h)
    q=y*y
    beta=.5-np.arctan(h)/pi
    side=tree(np.array([0.,1.,1/q]),1/R)
    r=x[:,None];s=S[None,:]
    def V(v):
        w=v*r
        n=np.maximum(0,np.ceil(np.log(w/s)/(-np.log(q))))
        return w**2*(-np.expm1(n*2*np.log(q)))/(1-q*q)-n*s*s
    F=V(q)
    for a in side:F+=2*V(a)
    D=(1/(pi*h)-beta)*(r*r-R*R)+F[-1:,:]-F-beta*np.maximum(s*s-r*r,0)
    return D,beta

def lp(R=10,m=10,n=20,ns=20,f=25,track=False,thin=1e-4,price='raw',lam='free',eta=0,fix=None,case=0,angles=(20,40,120),pair=True,mix=0):
    t0=monotonic()
    free=lam=='free'
    x=np.geomspace(1,R,n); x[-1]=R
    g=tree(np.array((0.,1.,1.)),1/R)*R
    if len(g)>10:g=g[-10:]
    S=np.unique(np.r_[np.geomspace(1,R,ns)[:-1],g[g>1.001]]) if ns else np.array([1.])
    hs=np.tan(np.radians(angles)/2)
    if len(angles)==3:
        seq=[]
        for h in hs:
            y=1/(np.hypot(h,1)+h)
            q=y*y
            side=tree(np.array([0.,1.,1/q]),1/R)
            a=q*R
            while a>1.001 and len(seq)<50:
                seq.append(a);a*=q
        S=np.unique(np.r_[S,seq])
    cut=len(S)-1
    w=cut+7
    V=np.eye(n) if free else np.array([x**a for a in lam]).T
    N=w+V.shape[1]+1
    def row():
        return np.zeros(N+1)
    rows=[];keys=[]
    for i,j in combinations_with_replacement(range(n),2):
        pass
    # columns=RHS, gammas, K, p, b,j,loss, lambdas, margin
    for e in range(2):
        for ix in combinations_with_replacement(range(n),3-e):
            a,b=R-x[ix[-2]],R-x[ix[-1]]
            if pair:
                # Two eroded triangles achieve diameter between vertices
                L=1/hs
                C=L[:,None]+L
                U=(a*a*(L*L+1))[:,None]+b*b*(1+L*L)-(2*a*b)*(1-L[:,None]*L)
                if U.max()<(2*R-a-b)**2-.0001:continue
            k=1/x[list(ix)]
            q=np.r_[0.,k] if e else k
            W,_,ang,A=assess(q,S*S,1.)
            v=row()
            v[:cut+1]=W
            v[cut+1]=A/R
            if e:
                v[cut+2]=np.sqrt(np.prod(x[list(ix)]))
                v[cut+4]=-1
            else:v[cut+3]=1
            beta=np.array([.25,.25] if e else [.25,.25,0])
            v[w+1:-1]=(ang[e:]-beta)@V[list(ix)]
            v[-1]=max(.1,W[0])
            keys.append(ix);rows.append(v)
    theta=.5-np.arctan(hs)/pi
    beta=np.maximum(.25,theta)
    if theta.min()<.25:beta[theta>.25]-=(.25-theta.min())*.5
    beta=beta*(1-mix)+mix/3
    for j,h in enumerate(hs):
        D,c=wm(R,S,x,h)
        for i in range(n):
            v=row()
            v[:cut+1]=D[i]
            v[cut+1]=(x[i]**2-R*R)/(pi*h*R)
            v[cut+2]=(x[i]-R)/h
            v[cut+5+j]=-1
            v[w+1:-1]=(beta[j]-c)*(V[-1]-V[i])
            v[-1]=min(R,max(.1,abs(v[0]))) if i<n-1 else 0
            keys.append(('h',round(float(h),4),i));rows.append(v)
    v=row()
    v[cut+3:cut+8]=[-(m-2),m,1,1,1]
    keys.append('total');rows.append(v)
    v=row();v[cut+3:cut+5]=[-1,1];keys.append('m');rows.append(v)
    if cut:
        v=row();v[0]=1-1e-4;v[1:cut+1]=1;keys.append('mass');rows.append(v)
    if free:
        for i in range(n-1):
            v=row();v[w+1+i]=1;v[w+2+i]=-1;keys.append(('λ',i));rows.append(v)
    M=np.array(rows)
    objective=np.r_[np.zeros(N-1),-1]
    bnd=[(0,None)]*cut+[(None,None)]*2+[(0,None)]*(N-cut-3)+[(None,None)]
    if free:bnd[w]=(0,0)
    z=linprog(objective,A_ub=csr_matrix(M[:,1:]),b_ub=M[:,0],bounds=bnd,method='highs')
    if not z.success:print('bad',R,z.message);return
    u=z.x
    print('R',R,angles,'m',m,'n',n,'S',len(S),'mass',round(u[:cut].sum(),6),'opt',round(u[-1],6),'geo',np.round(u[cut:w],5),'dt',round(monotonic()-t0,3),flush=True)
    if track:
        print('atoms',[(round(float(a),4),round(float(b),6)) for a,b in zip(S[1:],u[:cut]) if b>1e-6],flush=True)
        print('lambda',np.round(V@u[w:-1],4))
        print('tight',[(keys[i],round(float(z.ineqlin.marginals[i]),5)) for i in np.argsort(z.ineqlin.marginals)[:14]],flush=True)
    return u
if __name__=='__main__':
    for R in map(int,sys.argv[1:]):
        for z in [(60,60,60),(45,45,90),(30,30,120),(15,15,150),(4,4,172),(.3,.3,179.4),(10,30,140),(2,88,90),(1,9,170),(1,39,140)]:
            lp(R,angles=z,m=10,n=18,ns=40,track=z in [(4,4,172),(10,30,140)])
