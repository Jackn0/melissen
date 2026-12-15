from quad import *
from itertools import permutations
def radius(V,K):return (V@K)**-2
def fam(a,b,c):
    A=np.array([a,b,c])
    g=root(a,b,c)
    M=np.tile(A,[6,1])
    M[[0,1],[0,2]]=1
    M[np.arange(3,6),np.arange(3)]=g
    D=np.sqrt(M[:,0]*M[:,1]+M[:,1]*M[:,2]+M[:,0]*M[:,2])
    return np.c_[M,D]
def fast(a,b,c,K,omega=.5):
    Z=fam(a,b,c)
    Y=(Z@K.reshape(4,-1))**-2
    vals=Y.reshape(6,6,-1)
    p=np.sort(vals[:2].reshape(12,-1),axis=0)
    ii=np.argsort(vals[2:].reshape(24,-1),axis=0)
    q=np.take_along_axis(vals[2:].reshape(24,-1),ii,axis=0)
    # omega=1/2
    r=(p.cumsum(axis=0)/(.5*q.cumsum(axis=0)[1::2]))
    return r.min(axis=0)
def words(n):
    abc=np.eye(4)[:3];s=np.eye(4)[3]
    stack=[(abc,s,1)]
    W=[]
    while stack:
        t,s,m=stack.pop()
        u=t.sum(axis=0)+2*s
        W.append(np.r_[np.sort(u[:3]),u[3]])
        if m<n:
            for i in range(3):
                a,b=np.delete(t,i,axis=0)
                stack.append((np.array([a,b,u]),s+a+b,m+1))
    return np.unique(W,axis=0).T
def perm(K):return np.array([K[:,[0]] if False else K[list(i)+[3]] for i in permutations(range(3))]).transpose([1,0,2])
def test(n=1000):
    K0=words(6)
    K=perm(K0);print('words',K0.shape,flush=True)
    rng=np.random.default_rng(3);val=[]
    for _ in range(n):
        X=shape(*rng.uniform(.0001,1,3))
        if X is None or X[3]>1:continue
        v=[fast(*np.roll(X,i)[:3],K) for i in range(4)]
        d=np.array([np.min(u) for u in v]);q=np.array([np.argmin(u) for u in v])
        a=int(np.argmax([min(d[0],d[2]),min(d[1],d[3])]))
        j=a+2*int(d[a+2]<d[a])
        val.append(np.r_[d[j],X,d,K0[:,q[j]]])
    y=np.array(val); print(len(y),'failed',sum(y[:,0]<1))
    print(y[y[:,0].argsort()[:3]])
if __name__=='__main__':test(1500)
