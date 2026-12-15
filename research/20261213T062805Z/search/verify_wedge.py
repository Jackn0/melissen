"""Rigorous check at wedge opening 179.999 degrees, 10000 prefixes.

This tests one local alternative only. All enclosures use exact Fractions or
directed decimal arithmetic. Python Decimal.sqrt is nearest, so step outward.
"""
from fractions import Fraction as F
from decimal import Decimal as D, ROUND_CEILING, ROUND_FLOOR, localcontext
from heapq import heappush, heappop
import math

def alternating(t,typ,n=20):
    # Enclose the desired value by two consecutive partial sums, 0 <= t <= 1/5.
    assert 0<=t<=F(1,5)
    if typ=='atan':
        term=lambda j: t**(2*j+1)/(2*j+1)
    else:
        base=1 if typ=='sin' else 0
        term=lambda j: t**(2*j+base)/math.factorial(2*j+base)
    s=sum((-1)**j*term(j) for j in range(n))
    return min(s,s+(-1)**n*term(n)),max(s,s+(-1)**n*term(n))

def dec(v,up):
    with localcontext() as ctx:
        ctx.rounding=ROUND_CEILING if up else ROUND_FLOOR
        return D(v.numerator)/D(v.denominator)

def quarter(prec=65):
    # Machin's identity and x=pi/360000. C=sin x=cos(theta/2), S=cos x.
    a,b=alternating(F(1,5),'atan',55)
    u,v=alternating(F(1,239),'atan',18)
    x0,x1=(16*a-4*v)/360000,(16*b-4*u)/360000
    with localcontext() as ctx:
        ctx.prec=prec
        x0=F(dec(x0,False));x1=F(dec(x1,True))
        C0,C1=alternating(x0,'sin',8)[0],alternating(x1,'sin',8)[1]
        S0,S1=alternating(x1,'cos',8)[0],alternating(x0,'cos',8)[1]
        # H=C/(1+sqrt(1-C))², wedge bend factor b=(1+S)²/C²
        l=F(dec(1-C1,False).sqrt().next_minus())
        h=F(dec(1-C0,True).sqrt().next_plus())
        H0,H1=C0/(1+h)**2,C1/(1+l)**2
        Klo=(dec(((1+S0)/C1)**2,False),dec(1/H1**2,False),dec((1+1/C1)/H1,False))
        Khi=(dec(((1+S1)/C0)**2,True),dec(1/H0**2,True),dec((1+1/C0)/H0,True))
    return Klo,Khi

def bends(triple,upper,base,n,prec=65):
    b,x,y=triple
    q=[]
    z,u=D(0),D(1)
    def seed(k):
        heappush(q,(k,0))
    def cusp(a,t,c):
        v=(a*t+t*c+c*a).sqrt()
        r=v.next_plus() if upper else v.next_minus()
        k=a+t+c+2*r
        assert k>max(a,t,c)
        heappush(q,(k,2,a,t,c))
    def wedge(k):
        child=k*b
        assert child>k
        heappush(q,(child,1,k))
    with localcontext() as ctx:
        ctx.prec=prec;ctx.rounding=ROUND_CEILING if upper else ROUND_FLOOR
        if base:wedge(u)
        else:
            seed(x);seed(y);seed(y);wedge(x)
            for _ in range(2):cusp(z,u,y);cusp(z,x,y)
            cusp(u,y,y);cusp(x,y,y)
        out=[]
        for _ in range(n):
            k,tag,*ids=heappop(q)
            out.append(k)
            if tag==1:
                wedge(k);cusp(z,ids[0],k);cusp(z,ids[0],k)
            if tag==2:
                a,t,c=ids
                cusp(a,t,k);cusp(a,k,c);cusp(k,t,c)
        return out

def areas(triple,upper,base,n):
    ks=bends(triple,upper,base,n)
    with localcontext() as ctx:
        ctx.prec=65;ctx.rounding=ROUND_FLOOR if upper else ROUND_CEILING
        s=D(0);out=[]
        for k in ks:
            r=D(1)/k;s+=r*r;out.append(s)
        return out

if __name__=="__main__":
    n=10_000
    lo,hi=quarter()
    gl,gu=areas(hi,True,True,n),areas(lo,False,True,n)
    vl,vu=areas(hi,True,False,n),areas(lo,False,False,n)
    # Compare via exact rationals. Smallest margin among all prefixes.
    margins=[F(l)-F(h) for l,h in zip(gl,vu)]
    assert min(margins)>0
    low=F(vl[-1])/F(gu[-1])-1
    high=F(vu[-1])/F(gl[-1])-1
    assert F(-27759,10**15)<low<=high<F(-27757,10**15)
    print("179.999 deg: greedy dominates octahedral completion at all 10,000 prefixes.")
    print("Guaranteed final V/G - 1 interval: (-2.7759e-11, -2.7757e-11).")
    print("Min lower margin at N",margins.index(min(margins))+1)
    print("Greedy sum interval:",gl[-1],gu[-1])
    print("Alternative sum interval:",vl[-1],vu[-1])
