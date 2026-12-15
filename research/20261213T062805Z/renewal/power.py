from equal import *
def app(K,R):
    a=ang(K)[-1]
    qs=tree(K,1/R)
    f=np.r_[np.cumsum(qs[::-1]**2)[::-1],0]
    g=np.r_[np.cumsum(qs[::-1])[::-1],0]
    def base(X):
        k=np.searchsorted(qs,1/X)
        return (a-f[k])*X+(len(qs)-k)/X+.5*np.minimum(1/X,X)
    def linear(X):
        k=np.searchsorted(qs,1/X)
        return (a-f[k])*X-(len(qs)-k)/X+2*g[k]+.5*np.where(X>1,2-1/X,X)
    return base,linear
if __name__=='__main__':
    N=30000
    K=[np.array([0.,1.,1.]),np.ones(3)]
    d=.305686729
    ks=[app(x,N) for x in K]
    X=np.geomspace(1,N,10000)
    for L in (1,2,4,6,8,9,10,12,16,25):
        c=d*L**d
        print('L,c',L,round(c,4),'target',round(2*c/pi,4))
        for b,u in ks:
            E=b(X)-c*u(X/L)
            print('min',round(E.min(),6),'at',round(X[E.argmin()],4),'min>1000',round(E[X>1000].min(),5),'max>1000',round(E[X>1000].max(),5))
