"""Exploratory LP for bounded triangular cusp domains."""
import math,numpy as np
from scipy.optimize import linprog
from itertools import combinations
pi=math.pi
def s(a,b,c):return np.sqrt(a*b+b*c+c*a)
def d(a,b,c):return a+b+c+2*s(a,b,c)
def value(a,b,c,t=1):
    a,b,c=np.broadcast_arrays(a,b,c)
    def sub(a,b,c,s):
        k=a+b+c+2*s
        if np.min(k)>=1/t:return 0
        return np.maximum(1/k**2-t*t,0)+sub(a,b,k,s+a+b)+sub(a,c,k,s+a+c)+sub(b,c,k,s+b+c)
    return sub(a,b,c,s(a,b,c))
def geom(q):
    u=s(*q)
    h=1/u
    ang=np.arctan(q*h)
    e=np.divide(ang,q,out=np.broadcast_to(h,q.shape).copy(),where=q>0)
    A=np.sum(np.divide(h-e,q,out=np.zeros_like(e),where=q>0),axis=0)/pi
    return ang/pi,e,A,A-value(*q)+.5

def program(K,n=16,coupled=True,exps=(1,),m=7,debug=False,mx=0,monotone=True,inner=True,bonus=0):
    K=np.array(K,dtype=float)
    R=1/d(*K)
    if R<=1+1e-8:return None
    r=np.geomspace(1,R-mx,n)
    angles,ell,A,H=geom(K)
    def W(i,j,k):
        h=1/s(i,j,k)
        return np.arctan(h*i)/i if i else h
    P={}
    for i,j in combinations(range(3),2):
        P[i,j]=W(K[i],K[j],1/r)
        P[j,i]=W(K[j],K[i],1/r)
    valid={}
    outer=[]
    for i in range(3):
        j,g=(i+1)%3,(i+2)%3
        L=P[i,j][:,None]+P[i,g][None,:]+W(K[i],1/r[:,None],1/r[None,:])
        valid[g,j]=(L<=ell[i]+1e-9)
        valid[j,g]=valid[g,j].T
        outer.append(valid[g,j]|valid[j,g])
    inn=outer[0]|outer[1]|outer[2] if inner else np.ones_like(outer[0])
    # [H, K, exterior angles, cardinality total, pure, 3 sides, lambda]
    w=10+len(exps)
    def rows(I,U,beta):
        l=len(I);cols=len(U[0])
        q=np.vstack([np.tile(K[list(I)][:,None],(1,cols)),1/r[U]])
        a,e,Y,h=geom(q)
        C=np.zeros((cols,w+1))
        C[:,0]=h
        C[:,1]=Y+np.sum(a[l:]*r[U]**2,axis=0)
        C[:,2+np.array(I,dtype=int)]=e[:l].T
        if l<=1:
            C[:,5]=1
            C[:,6 if not l else 7+I[0]]=1
        for i,ex in enumerate(exps):
            C[:,10+i]=np.sum((a[l:]-beta)*((r[U]**ex) if ex>0 else np.maximum(0,r[U]+ex)),axis=0)
        C[:,-1]=h
        return C
    blocks=[]
    U=np.where(np.triu(np.ones((n,n),dtype=bool))[:,:,None]&np.triu(inn)[None,:,:])
    U=np.array(U)
    for j in range(1 if monotone else 3):
        beta=np.full((3,1),.25);beta[2-j]=0
        blocks.append(rows((),U,beta))
    anchors=[]
    for i in range(3):
        I=((i+1)%3,(i+2)%3)
        U=np.array(np.where(np.triu(outer[i] if coupled else np.ones_like(inn))))
        blocks.append(rows((i,),U,.25))
        anchors.append(rows(I,np.arange(n)[None,:],.25+angles[i]/2))
    lhs=np.r_[-H,A,ell,2*m-2,m-2,1,1,1,np.zeros(len(exps)),0]
    if coupled:
        L=np.where(valid[0,1][:,:,None]&valid[0,2][:,None,:]&valid[1,2][None,:,:])
    else:
        L=np.indices((n,n,n)).reshape(3,-1)
    C=sum(B[I] for B,I in zip(anchors,L))
    # extra cost λ * counts distributed over nonanchor faces
    C[:,:-1]+=np.r_[lhs[:-1][0],np.zeros(w-1)]
    C[:,1:]-=lhs[1:]
    C[:,-1]=H
    blocks.append(C)
    if not len(C):
        if debug:print('empty')
        return None
    mat=np.vstack(blocks)
    bnd=[(None,None)]*4+[(0,None)]*5+([(0,None)]*len(exps) if monotone else [(None,None)]*len(exps))+[(None,None)]
    result=linprog(np.r_[np.zeros(w-1),-1],A_ub=mat[:,1:],b_ub=mat[:,0],bounds=bnd,method='highs')
    if not result.success:
        if debug:print('fail',result.message)
        return None
    if debug:
        print('K',K,'R',R,'opt',round(result.x[-1],6),'coeff',np.round(result.x,5))
        print('angle coeff corrected',result.x[1:4])
    return result.x

if __name__=='__main__':
    for y in [(0,1,1),(0,1,1.5),(0,1,2),(0,1,3),(0,1,5),(0,1,8),(0,1,12),(1,1,1),(1,1,2),(1,1,5),(1,2,2),(1,2,4),(1,4,4)]:
        out=[]
        for exps in [(1,),(.5,1,2)]:
            for coupled,inner in [(False,False),(True,True)]:
                x=program(np.array(y)/64,26,coupled=coupled,inner=inner,exps=exps)
                out.append(None if x is None else round(float(x[-1]),6))
        print(y,out,flush=True)
