"""Numerical exploration of half-cone sums on a flower. Not a proof."""
from math import *
import random,sys
from collections import Counter
from functools import lru_cache
def quadr(x,y,k):
    v=complex(x,0);w=complex(y,1/x)
    return v,w,k*w-v,w-(2/k)*v
def regular(n,x=1,y=0):
    a=pi/n
    z=1/sqrt(sin(a))
    return tuple(z*complex(x*cos(i*a)+y*sin(i*a),sin(i*a)/x) for i in range(n))
def points(V,r):
    for z,w in zip(V,(*V[1:],-V[0])):
        for i in range(1,1+ceil(r*abs(w))):
            x=i*z
            for j in range(1+ceil(r*abs(z))):
                p=abs(x+j*w)
                if p<=r:yield p*p
def values(V,S):
    r=sqrt(36*max(S)/pi)
    G=list(points(V,r))
    return tuple(1-1/s+2*sum(exp(-pi*s*x)-exp(-pi*x/s)/s for x in G) for s in S)
def random_quads(n):
    for j in range(n):
        k=random.uniform(1,2)
        x=2**random.uniform(-2,2)
        y=random.uniform(-4,4)
        yield quadr(x,y,k)
def random_regular(n):
    for j in range(n):
        m=random.randrange(4,12)
        x=2**random.uniform(-2,2)
        y=random.uniform(-4,4)
        yield regular(m,x,y)
def summary(V,S):
    lo={};hi={};c=Counter()
    for v in V:
        cond=min(map(abs,v))>=1.
        vs=values(v,S)
        for j,q in enumerate(vs):
            key=cond,j
            if q<-1.e-8:c[key,"neg"]+=1
            if q>1.e-8:c[key,"pos"]+=1
            if key not in lo or lo[key][0]>q:lo[key]=(q,v)
            if key not in hi or hi[key][0]<q:hi[key]=(q,v)
    print(c)
    for key in lo:
        print(key,lo[key][0],hi[key][0])
        if lo[key][0]<-1.e-6 or hi[key][0]>2:print("extremes",lo[key],hi[key])
if __name__=='__main__':
    import signal
    signal.alarm(90);random.seed(283333)
    S=(1.1,1.5,2,4,8,16,32)
    for n in range(3,13):print(n,values(regular(n),S))
    summary(random_quads(1200),S)
    summary(random_regular(300),S)
