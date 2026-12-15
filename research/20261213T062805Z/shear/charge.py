import numpy as np
def check(L,N=200):
 X,Y=np.meshgrid(np.linspace(.004,1,N),np.linspace(.004,1,N))
 # X=1/a, Y=1/b, w=c/(ab) between X and X+Y
 def excess(s):return np.maximum(0,(1-s)*(1-L*(2*s-1))/s)
 def draw(s):return np.maximum(0,excess(np.maximum(s,.5)))*(s<1)
 def weight(s,w):
    upper=np.sqrt(np.maximum(0,4-w*w))
    return np.where(upper>=1.001,draw(np.maximum(s,1/np.maximum(upper,1))),0)
 best=1.;where=None
 for h in np.linspace(.002,1,N):
    w=X+h*Y
    V=X*Y/w
    e=np.maximum(0,w-1)
    T=L*(3-w-(X*X+Y*Y)/w)-e
    U=weight(X,Y*V/X)+weight(Y,X*V/Y)+weight(V,w)
    d=np.where((X>=Y)&(T>=-1e-8),T-U,1.)
    i=np.unravel_index(np.argmin(d),d.shape)
    if d[i]<best:best=d[i];where=(X[i],Y[i],V[i],T[i],U[i])
 print(L,best,where)
if __name__=='__main__':
 for L in [2.,2.25,2.5,3.,3.5,4.,5.]:check(L,100)
