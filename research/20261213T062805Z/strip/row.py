"""Normalize the width to 2, radii to 1. Numerical diagnostic only."""
from math import sqrt,pi
from functools import lru_cache
@lru_cache(maxsize=100000)
def V(M,a,b,c):
    k=a+b+c+2*sqrt(a*b+b*c+a*c)
    if k>=M:return 0.
    return 1/k**2-1/M**2+V(M,a,b,k)+V(M,b,c,k)+V(M,c,a,k)

def strip(M):
    S=(1-1/M**2)/2+V(M,0,1,1)
    r=2/(2+sqrt(3))
    k=1/r
    Q=(max(r*r-1/M**2,0)+V(M,0,k,k)+V(M,k,k,k))/r
    return S,Q,(2/pi-Q)/(2/pi-S)

if __name__=='__main__':
    for M in (2,3,4,5,6,7,8,10,12,14,16,20,24,32,48,64,100,200,500,1000,2000,5000):
        S,Q,ratio=strip(M)
        print(M, S, Q, ratio)
