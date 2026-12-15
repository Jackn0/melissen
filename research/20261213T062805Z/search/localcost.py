"""Diagnostic strip model. Cost in units of H(0,1,1;t)."""
from math import sqrt,pi,atan
from functools import lru_cache
def h(a,b,c,t):
    k=a+b+c+2*sqrt(a*b+b*c+c*a)
    if t*k>=1: return area(a,b,c)+t*t/2
    return h(a,b,k,t)+h(a,c,k,t)+h(b,c,k,t)
def area(a,b,c):
    if a==0:
        r,s=1/b,1/c
        return ((r+s)*sqrt(r*s)-r*r*atan(sqrt(s/r))-s*s*atan(sqrt(r/s)))/pi
    x,y,z=1/a,1/b,1/c
    u=sqrt(x*y*z/(x+y+z))
    return (u*(x+y+z)-sum(r*r*atan(u/r) for r in [x,y,z]))/pi
if __name__=='__main__':
 for t in [.6,.4,.3,.25,.20,.15,.1,.09,.08,.05,.04,.03,.02,.01,.003,.001,.0005]:
    b=h(0,1,1,t)
    r=2/(2+sqrt(3))
    p=h(1/r,1/r,1/r,t)
    q=h(0,1/r,1/r,t)
    ratio=(2*p+2*q)/(2*r*b)
    print(t,'unit',round(b,6),'tri ratio',round(2*p/(b*r*r*sqrt(3)),5),'wall ratio',round(2*q/(b*2*r*r),5),'hex total',round(ratio,5))
