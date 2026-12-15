"""Necessary conditions for a single mixed normalizing price on equal faces."""
import sys,math
sys.path.insert(0,'../balance')
from coupled import *
def curves(R,X,S):
    k=[np.array((0.,1.,1.)),np.ones(3)]
    out=[]
    for K in k:
        rr=tree(K,1/R)
        f=np.r_[np.cumsum(rr[::-1]**2)[::-1],0]
        A=ang(K)[-1]
        y=S[None,:]/X[:,None]
        n=np.searchsorted(rr,y)
        H=A-f[n]+(len(rr)-n)*y*y+.5*np.minimum(1,y*y)
        out.append(H*X[:,None])
    return out
def opt(R,n=400,step=.01,price=True,display=True):
    k=np.linspace(0,np.log(R),n)
    X=np.exp(k)
    S=X
    A,B=curves(R,X,S)
    # scaled charges K, p, gap.
    U=np.r_[A,B]
    Q=np.r_[X*2/pi,X*np.sqrt(3)/pi]/R
    P=np.r_[np.ones(n),np.zeros(n)]
    M=np.column_stack([U[:,1:],Q,P,np.r_[1-X/R,np.ones(n)]])
    M=np.vstack((M,np.r_[np.ones(n-1),0,0,0]))
    rhs=np.r_[U[:,0],1-step]
    bounds=[(0,None)]*(n-1)+[(None,None)]*3
    result=linprog(np.r_[np.zeros(n+1),-1],A_ub=M,b_ub=rhs,A_eq=M[n-1:n],b_eq=rhs[n-1:n],bounds=bounds,method='highs')
    if not result.success:print('bad',result.message);return
    g=result.x
    print('R',R,n,'price',np.round(g[-3:],5),'mass',round(sum(g[:-3]),6),'atoms',sum(g[:-3]>1e-7))
    if display:
        print('atoms',[(round(float(s),3),round(float(a),5)) for s,a in zip(X[1:],g[:-3]) if a>1e-4][:30])
        dual=result.ineqlin.marginals[:2*n]
        t=len(dual)
        print('tight',[(i//n,round(float(X[i%n]),3),round(float(-dual[i]),4)) for i in range(t) if dual[i]<-.0001][:20])
    return X,g,A,B
if __name__=='__main__':
    for R in [10,20,40,80,160,320,640,1280,2560,5000]:opt(R,n=270,display=R in (80,640,5000))
