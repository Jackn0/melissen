import sys,numpy as np
sys.path.insert(0,'../balance')
from coupled import *
def gcurve(K,p,limit=4000):
    q=tree(K,1/limit)
    A=ang(K)[-1]
    delta=1.305686729
    alpha=2-p
    a=delta-p
    c=a/alpha
    C=(1-c)
    def corr(r):
        if p==0:return 1-a*np.log(r)
        return 1-a/alpha-2*a/alpha*((r**p-1)/p)
    out=[]
    for R in [1,2,3,4,6,8,12,16,32,64,100,200,400,1000,2000,4000]:
        r=q[q>1/R]*R
        H=A*R*R-np.sum(r*r)
        B=C*H+np.sum(corr(r))+corr(R)/2
        out.append(B/(C*R**p))
    return np.array(out)
if __name__=='__main__':
    for K in [np.array((0.,1.,1.)),np.ones(3)]:
        for p in [0,.25,.5,.75,.85,.95,1.,1.1,1.2,1.29]:
            print(K[0],p, np.round(gcurve(K,p),3))
