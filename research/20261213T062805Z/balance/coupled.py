"""Numerical tests for combining the threshold with larger threshold inequalities."""
import math,sys,numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from itertools import combinations_with_replacement,combinations
from time import monotonic
pi=math.pi
def root(a,b,c):return a+b+c+2*math.sqrt(a*b+b*c+c*a)
def tree(K,t):
    q=[K];u=[]
    M=1/t
    while q:
        a,b,c=q.pop();k=root(a,b,c)
        if k>=M-1e-13:continue
        u.append(1/k);q.extend(((a,b,k),(a,c,k),(b,c,k)))
    return np.sort(u)
def ang(K):
    a,b,c=K
    h=1/math.sqrt(a*b+a*c+b*c)
    alpha=np.arctan(h*K)/pi
    area=h*np.sum(np.divide(1,K,out=K*0,where=K>0))/pi
    gap=area-np.sum(np.divide(alpha,K*K,out=K*0,where=K>0))
    return h,alpha,area,gap
def assess(K,S,t,geom=False):
    h,a,d,g=ang(K)
    r=tree(K,t)**2
    v=np.searchsorted(r,S,side='right')
    sums=np.r_[np.cumsum(r[::-1])[::-1],0]
    H=g+(len(r)-v+.5)*S-sums[v]
    extra=np.maximum(0,S[None,:]-np.divide(1,K*K,out=K*0+1000,where=K>0)[:,None])
    return H-np.sum(extra*a[:,None],axis=0),h,a,d
def attempt(shape,k,n=14,m=40,hall=True,allp=True,track=False,cap=True,base_zeros=False,geom=3):
    t=1/k
    K=np.array(shape)/root(*shape)
    r=np.geomspace(t,1,n)
    b=tree(K,t)
    g=np.unique(np.round(b,12))
    if len(g)>100:g=g[np.unique(np.round(np.geomspace(1,len(g),100)).astype(int))*(-1)]
    S=np.unique(np.r_[t,g[g>t+1e-8],np.geomspace(t,1,m)])**2
    nd=len(S)-1;tot=nd+n+8
    M,H,angles,Y=assess(K,S,t)
    rows=[];tags=[]
    def W(i,j,k):
        h=1/np.sqrt(i*j+j*k+k*i)
        return np.arctan(h*i)/i if i else h
    g0=np.array([W(*np.roll(K,i)) for i in (0,-1,-2)])
    P={}
    for i,j in combinations(range(3),2):
        P[i,j]=W(K[i],K[j],1/r)
        P[j,i]=W(K[j],K[i],1/r)
    valid={}
    outer=[]
    for i in range(3):
        j,g=(i+1)%3,(i+2)%3
        L=P[i,j][:,None]+P[i,g][None,:]+W(K[i],1/r[:,None],1/r[None,:])
        valid[g,j]=(L<=g0[i]+1e-9)
        valid[j,g]=valid[g,j].T
        outer.append(valid[g,j]|valid[j,g])
    inner=outer[0]|outer[1]|outer[2]
    pairs={}

    def add(I):
        l=sum(i<0 for i in I)
        if l==1 and not outer[-I[0]-1][I[1],I[2]]:return
        if l==0 and not inner[I[1],I[2]]:return
        q=np.array([K[-i-1] if i<0 else 1/r[i] for i in I])
        G,h,A,P=assess(q,S,t)
        # LP goal to maximize z where G_t-z >= gamma*G_s + corrections.
        # area and corner sine resources, vertex betas.
        row=np.zeros(tot)
        row[:nd]=G[1:]/M[0]
        row[-1]=1
        if geom>=1:
            row[-8]=P/Y
        if geom>=2:
            for j in range(l):
                e=-1-I[j]
                row[-7+e]=A[j]/angles[e] if K[e] else h/H
        if geom>=3 and l==2:
            e=3-(-1-I[0])-(-1-I[1])
            row[-4+e]=1
        for j in range(l,3):
            row[nd+I[j]]+=A[j]
        choices=[]
        if hall:
            if l==2:
                row[nd+I[-1]]-=.25+angles[3-(-1-I[0])-(-1-I[1])]/2
                choices.append(row)
            else:
                for j in range(1 if l else 3):
                    rr=row.copy()
                    for i in range(3):
                        if i!=j:rr[nd+I[i]]-=.25
                    choices.append(rr)
        else:
            if l==2:row[nd+I[2]]-=1/3
            else:
                row[nd+I[l]]-=1/3;row[nd+I[l+1]]-=1/6
            choices.append(row)
        for j,rr in enumerate(choices):
            sc=max(G[0]/M[0],t*t/M[0])
            rr[-1]=sc
            if l==2:
                pairs[3-(-1-I[0])-(-1-I[1]),I[2]]=np.r_[rr,G[0]/M[0]]
            else:
                rows.append(np.r_[rr,G[0]/M[0]]);tags.append((*I,j))
    for l in range(3):
        for E in combinations((-1,-2,-3),l):
            for J in combinations_with_replacement(range(n),3-l):
                add(E+J)
    I,J,Q=np.where(valid[0,1][:,:,None]&valid[0,2][:,None,:]&valid[1,2][None,:,:])
    for i,j,g in zip(I,J,Q):
        rows.append(pairs[0,i]+pairs[1,j]+pairs[2,g]);tags.append(('a',i,j,g))
    if not hall:
        for i in range(n-1):
            row=np.zeros(tot+1);row[nd+i]=1;row[nd+i+1]=-1;rows.append(row)
    if cap:
        row=np.zeros(tot+1);row[:nd]=1;row[-1]=1;rows.append(row)
    e=np.r_[M[1:]/M[0],np.zeros(n),np.ones(7),0]
    fix=np.r_[np.zeros(tot-1),-1]
    mat=np.array(rows)
    bnd=[(0,1 if allp else 0)]*nd+[(None,None)]*(n+8)
    if base_zeros:bnd[nd+n:-1]=[(0,0)]*7
    result=linprog(fix,A_ub=csr_matrix(mat[:,:-1]),b_ub=mat[:,-1],A_eq=e[None,:],b_eq=[1],bounds=bnd,method='highs')
    if not result.success:print('fail',result.message);return
    x=result.x
    print('shape',shape,'k',k,'n',n,'hall',hall,'mix',allp,'opt',round(x[-1],7),'scale',round(1-x[:nd]@e[:nd],5),'count',sum(x[:nd]>1e-6),'sum',round(sum(x[:nd]),5),flush=True)
    if track:
        print('coeff',[(round(S[i+1]**-.5,4),round(v,4)) for i,v in enumerate(x[:nd]) if v>1e-7])
        print('ang',np.round(x[nd:nd+n],4),'geom',np.round(x[-8:],4))
        print('tight',[(tags[i],round(-v,4)) for i,v in enumerate(result.ineqlin.marginals) if v<-1e-6 and i<len(tags)][:30])
    return x
if __name__=='__main__':
    for k in map(int,sys.argv[1:]):
        for shape in [(1,1,1),(0,1,1),(0,1,10)]:
            for allp,hall in [(False,True),(True,False),(True,True)]:
                attempt(shape,k,16,m=25,hall=hall,allp=allp)

