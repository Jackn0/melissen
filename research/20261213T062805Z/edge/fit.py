"""Finite guesses for bounded-radius face inequality."""
from fixed import *
from lp import frames,interior
def enrich(rng,n,t,deg):
    yield from frames(rng,n,t,deg)
    M=(1-t/2)**2
    a=t+(M-t)*rng.random(n)
    b=t+(M-t)*rng.random(n)
    b[:n//3]=a[:n//3]
    b[n//3:n//2]=M
    a[n//2:n*3//4]=1
    b[n*3//4:]=t
    for k in range(3):
        if not k:c=(a+b-a*b)**2/(4*a*b)
        elif k==1:c=(a**-.5+b**-.5)**-2
        else:c=(a+b-a*b)**2/(4*a*b)*rng.random(n)
        r=np.array([a,b,c,np.pi-np.arcsin((b-a)/(b+a)),np.zeros(n)])
        if k==1:r[3]=np.arcsin((b-a)/(b+a))
        mat,ok=interior(r,t,deg)
        ok&=(c>=t-1.e-11)&(c<=M+1e-11)
        yield mat[ok],r[:,ok].T,'extra'
if __name__=='__main__':
    prepare()
    lp.frames=enrich
    np.set_printoptions(precision=9,floatmode="fixed")
    c=lp.solve(1/9,3,40,10000)
    print(c)
    from extrema import probe
    for i in (True,False):
        for j in range(3):
            print(i,j,min(probe(i,j,c,k) for k in [42,51,37]),flush=True)

