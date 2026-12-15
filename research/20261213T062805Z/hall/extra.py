"""Exploratory charged faces for primitive L cores in physical coordinates."""
from fit import *
import scipy.sparse as sp
from itertools import combinations_with_replacement as com
from itertools import product
from math import sqrt
def sample(abc,t,alpha='auto',steps=32,cap=1):
    # exterior bends, normalize max greedy to 1
    a,b,c=abc
    k=a+b+c+2*sqrt(a*b+a*c+b*c)
    v=np.array([a,b,c])/k
    S=1/np.sqrt(v[0]*v[1]+v[0]*v[2]+v[1]*v[2])
    C=np.arctan(S*np.maximum(v,1.e-15))*4/np.pi
    if alpha=='auto':alpha=C/2
    elif alpha=='big':alpha=[0,0,1]
    elif alpha=='small':alpha=[1,0,0]
    elif alpha=='uniform':alpha=[1/3]*3
    rr=np.geomspace(t,cap,steps)
    r=np.r_[1/np.maximum(v,1.e-15),rr]
    M=3+steps
    def volume(ids):
        X,Y,Z=(np.where(r[i]>1.e12,0,r[i]) for i in ids)
        return h(X,Y,Z,t)
    def area(ids):
        X,Y,Z=(r[i] for i in ids)
        s=np.sqrt(X*Y*Z/(X+Y+Z))
        return sum(np.where(w>1.e12,0,w*w*(s/w-np.arctan(s/w))) for w in [X,Y,Z])/np.pi
    def unit(x):return tuple(np.array([i]) for i in x)
    ref=volume(unit([0,1,2]))[0];A=area(unit([0,1,2]))[0]
    # multipliers of total area, exterior arc lengths, cost per corner, beta-alpha inside
    target=np.zeros(7+steps)
    target[0]=1
    target[1:7]=1
    tables=[]
    for kind in [0,1,2]:
        iterator=com(range(3,M),3) if not kind else (
            ((i,j,l) for i in range(3) for j,l in com(range(3,M),2)) if kind==1 else
            ((i,j,l) for i in range(3) for j in range(i+1,3) for l in range(3,M)))
        trip=np.array(list(iterator));x,y,z=trip.T
        a,b,c=r[x],r[y],r[z]
        s=np.sqrt(a*b*c/(a+b+c))
        ang=np.arctan(s[:,None]/r[trip])*4/np.pi
        H=volume((x,y,z))/ref
        AA=(area((x,y,z))+np.sum(ang[:,kind:]*r[trip[:,kind:]]**2,axis=1)/4)/A
        for mask in (range(3) if kind==0 else [-1]):
            mat=np.zeros((len(H),len(target)))
            mat[:,0]=AA
            for i in range(kind):mat[np.arange(len(H)),1+trip[:,i]]=ang[:,i]/C[trip[:,i]]
            if kind==2:mat[np.arange(len(H)),4+3-x-y]=1
            for i in range(kind,3):
                beta=(1 if i!=mask else 0)
                if kind==2:beta=1+np.array(alpha)[3-x-y]
                mat[np.arange(len(H)),4+trip[:,i]]+=ang[:,i]-beta
            E=np.zeros((len(H),steps**2))
            if kind<=1:
                for i,j in ([(0,1),(0,2),(1,2)] if not kind else [(1,2)]):
                    E[np.arange(len(H)),(trip[:,i]-3)*steps+(trip[:,j]-3)]+=-1 if kind else 1
            tables.append((sp.csr_matrix(np.column_stack((mat,E,H))),np.c_[a,b,c,np.full_like(a,mask)]))
    A0=sp.vstack([q[0] for q in tables]);D=np.vstack([q[1] for q in tables])
    res=linprog(np.r_[-target,np.zeros(steps**2)],A_ub=A0[:,:-1],b_ub=A0[:,-1].toarray().ravel(),bounds=[(-5,5)]*len(target)+[(0,20)]*steps**2,method='highs')
    if not res.success:raise RuntimeError(res.message)
    q=-res.ineqlin.marginals
    return -res.fun,res.x,np.c_[q,D][np.argsort(-q)]
if __name__=='__main__':
 for v in [(0,1,1),(1,1,1),(0,.2,1),(.1,.3,1),(0,.02,1)]:
    for a in ['auto','big','small']:
      x=[sample(v,t,a,18)[0] for t in [.5,.4,.33,.25,.2,.15,.10,.05,.025]]
      print(v,a,np.round(x,4))

