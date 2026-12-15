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

def lp(R=10,m=10,n=20,ns=20,f=25,track=False,thin=1e-4,price='raw',lam='free',eta=0,fix=None,case=0):
    t0=monotonic()
    free=lam=='free'
    x=np.geomspace(1,R,n); x[-1]=R
    g=tree(np.array((0.,1.,1.)),1/R)*R
    if len(g)>10:g=g[-10:]
    S=np.unique(np.r_[np.geomspace(1,R,ns)[:-1],g[g>1.001]]) if ns else np.array([1.])
    cut=len(S)-1
    w=cut+5
    V=np.eye(n) if free else np.array([x**a for a in lam]).T
    N=w+V.shape[1]+1
    def row():
        return np.zeros(N+1)
    rows=[];keys=[]

    # columns=RHS, gammas, K, p, b,j,loss, lambdas, margin
    for e in range(2):
        for ix in combinations_with_replacement(range(n),3-e):
            a,b=R-x[ix[-2]],R-x[ix[-1]]
            if 4*(a*a+b*b+a*b)<(2*R-a-b)**2:continue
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
    # anchor bound, h=tan half-angle
    events=[1/np.sqrt(R)]
    events.extend((1/np.sqrt(R))**(1/np.arange(1,11)))
    hs=np.r_[thin,np.geomspace(.002,.1,12),np.linspace(.1,1.,f),np.geomspace(1.05,1000,max(8,f//3)),[(1-y*y)/(2*y) for y in events]]
    for h in [1/np.sqrt(3)]:
        D,c=wm(R,S,x,h)
        for i in range(n-1):
            v=row()
            v[:cut+1]=D[i]
            v[cut+1]=(x[i]**2-R*R)/(pi*h*R)
            v[cut+2]=(x[i]-R)/h
            v[cut+5]=-1/3 if h<=1 else -1/3
            if h>1:v[w+1:-1]=(.25-c)*(V[-1]-V[i])
            v[-1]=min(R,max(.1,abs(v[0])))
            keys.append(('h',h,i));rows.append(v)
    v=row()
    v[cut+3:cut+6]=[-(m-2),m,1]
    keys.append('total');rows.append(v)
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
    print('R',R,'m',m,'n',n,'S',len(S),'mass',round(u[:cut].sum(),6),'opt',round(u[-1],6),'geo',np.round(u[cut:w],5),'dt',round(monotonic()-t0,3),flush=True)
    if track:
        print('atoms',[(round(float(a),4),round(float(b),6)) for a,b in zip(S[1:],u[:cut]) if b>1e-6],flush=True)
        print('lambda',np.round(V@u[w:-1],4))
        print('tight',[(keys[i],round(float(z.ineqlin.marginals[i]),5)) for i in np.argsort(z.ineqlin.marginals)[:14]],flush=True)
    return u
if __name__=='__main__':
    for R in map(int,sys.argv[1:]):
        for m in [10,50]:lp(R,m=m,n=20,ns=36,f=50,track=m==10)

