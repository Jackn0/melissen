"""Check the spline, the shear weight and one weighted integral using only integers/rationals."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
import sys

def check(test):
    if not test:
        raise ValueError("unproved")
b=Q(537,1000)
d=(1+b)/2
v=2/d-2
c=Q(2,25)
pi_lo=Q(314159,100000)
def mul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for j,m in enumerate(a):
        for k,n in enumerate(b):
            r[j+k]+=m*n
    return r
def add(a,b,s=1):
    r=[0]*max(len(a),len(b))
    for i,x in enumerate(a):
        r[i]=x
    for i,x in enumerate(b):
        r[i]+=x*s
    return r
def deriv(p):
    return [x*j for j,x in enumerate(p)][1:]
def scale(p,k):
    return [x*k for x in p]
def value(p,x):
    r=0
    for y in p[::-1]:
        r=r*x+y
    return r
def subs(p,a,b):
    r=[p[-1]]
    for x in p[-2::-1]:
        r=add([x],mul(r,[a,b]))
    return r
def bernstein(p):
    k=len(p)-1
    return [sum(p[l]*Q(comb(j,l),comb(k,l)) for l in range(j+1)) for j in range(k+1)]
def positive(p,k=0):
    if min(bernstein(p))>=0:return 1
    if k>24: raise ValueError(("sign",p))
    return sum(positive(subs(p,Q(i,2),Q(1,2)),k+1) for i in (0,1))

@lru_cache(None)
def power(x):
    # enclose x^v, 0<=x<=1
    check(0<=x<=1)
    n,m=v.numerator,v.denominator
    g=1<<60
    a,b=0,g
    rhs=x.numerator**n*g**m
    c=x.denominator**n
    while b-a>1:
        k=(a+b)//2
        if k**m*c<=rhs:a=k
        else:b=k
    return Q(a,g),Q(b,g)

def main(filename):
    h,s,t,o=([Q(int(x),10**9) for x in line.split()] for line in open(filename))
    n=len(h)-1
    check(n<=200 and len(s)==len(t)==len(o)==n+1 and min(o)>=0)
    poly=[]
    leaves=0
    for i in range(n):
        f=[h[i],s[i],3*(h[i+1]-h[i])-2*s[i]-s[i+1],2*(h[i]-h[i+1])+s[i]+s[i+1]]
        w=[t[i],t[i+1]-t[i]]
        z=[Q(i,n),Q(1,n)]
        D=lambda p:mul([i,1],deriv(p))
        a=add(f,mul(z,w),6)
        poly.append(f)
        for p in [w,add(w,D(w),-1),add(scale(f,2),D(f),-1),
                  add(scale(f,4),D(D(f)),-1)]:
            leaves+=positive(p)
        leaves+=positive(add([Q(6,5)],f,-1))
        if i<n*Q(1,4):
            leaves+=positive(add(f,[Q(3,4)],-1))
        if i<n*Q(1,2):
            leaves+=positive(f)
    check(h[0]>0)
    print("spline and shear",n,leaves)
    def H(r):
        i=min(n-1,int(r*n))
        return value(poly[i],r*n-i)
    # Integral: 2/d sum int_{i/n}^{(i+1)/n} z^(v-1)*H(z) dz
    integral=0
    for i,p in enumerate(poly):
        a=Q(i,n);u=Q(i+1,n)
        f=subs(p,-i,n)
        F=[x/(v+j) for j,x in enumerate(f)]
        A=value(F,a);U=value(F,u)
        integral+=min(U*r for r in power(u))-max(A*r for r in power(a))
    integral*=2/d
    check(integral*b>1)
    print("integral floor_1e9",int(integral*10**9),"times b floor_1e9",int(integral*b*10**9))
if __name__=='__main__':
    main(sys.argv[1] if len(sys.argv)>1 else 'fit_5370_48_3.dat')

