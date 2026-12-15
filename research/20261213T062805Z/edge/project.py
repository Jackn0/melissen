"""Test two translation-invariant edge weights in a half-plane."""
from math import sqrt, atan, pi, cos, sin, atan2
from functools import lru_cache
@lru_cache(200000)
def gain(t,a,b,c):
    k=a+b+c+2*sqrt(a*b+b*c+c*a)
    if k*t>=1:return 0
    return 1/k**2-t**2+gain(t,a,b,k)+gain(t,b,c,k)+gain(t,c,a,k)
def H(t,a,b,c=0):
    A,B,C=1/a,1/b,1/c if c>0 else 0
    h=1/sqrt(A*B+B*C+C*A)
    area=sum(r*h-r*r*atan(h/r) for r in (a,b,c) if r>0)
    return area/pi+t*t/2-gain(t,A,B,C)
def triangle(t,a,b,c,tilt,method):
    # A=(0,a), B=(2 sqrt(ab), b), C=(2 sqrt(ac), c) if c=harmonic
    angle=atan2(b-a,2*sqrt(a*b))+tilt
    def edge(a,b,f):
        x,y=(a+b)*cos(f),(a+b)*sin(f)
        if method==1:return x*H(t,a,b)/(2*sqrt(a*b))
        if method==2:return (1 if x>0 else -1)*H(t,(a+b-y)/2,(a+b+y)/2)
        if method==3:return (1 if x>0 else -1)*H(t,a,b)
    h=sqrt(a*b*c/(a+b+c))
    v=edge(a,b,angle)-edge(a,c,angle-2*atan(h/a))-edge(c,b,angle+2*atan(h/b))
    return v-H(t,a,b,c)
if __name__=='__main__':
 for a,b in [(1,4),(1,1)]:
    c=1/(a**-.5+b**-.5)**2
    for t in [.01,.05,.1,.2]:
        for m in [1,2,3]:
            print(a,b,t,m,*(round(triangle(t,a,b,c,f,m),10) for f in [-0.01,0,.01,.4,1.1]))
