import numpy as np,os
from pathlib import Path
def graphs(m,n=None):
    with open(Path(__file__).resolve().parent.parent/'search'/f'axis{m}.in') as f:
        a,b=map(int,f.readline().split())
        for k in range(min(n or b,b)):
            faces=np.fromstring(f.readline(),sep=' ',dtype=int).reshape(-1,3)
            coef=np.array([np.fromstring(f.readline(),sep=' ') for i in range(m)])/2**36
            yield faces,coef
def values(F,C,d=None):
    K=np.r_[np.ones(3),C@np.array([1.,1.,1.,np.sqrt(3)])]
    W=np.zeros((len(K),len(K)))
    def add(x,sig=1):
        v=K[x]
        c=sig*np.sqrt(np.sum(v*np.roll(v,-1)))
        for i,j in zip(x,np.roll(x,-1)):
            W[i,j]+=c/(K[i]+K[j]);W[j,i]+=c/(K[i]+K[j])
    for f in F:add(f)
    add(np.arange(3),-1)
    return W
def test():
    for m in range(3,10):
        vals=[]
        for F,C in graphs(m,180):
            W=values(F,C)
            A=W[W>0]
            vals.append([A.min(),A.max(),A.sum()/2,6*m-6,A.sum()/2-(6*m-6),np.sum(np.log(A))/len(A),np.mean(1/A)])
        print(m,np.round(np.min(vals,axis=0),5),np.round(np.max(vals,axis=0),5))
if __name__=='__main__':test()
