"""Exact rational checks of the four rows in SIX.md. No floating point."""
from fractions import Fraction as F
from math import isqrt


def root(x):
    scale=10**10
    k=isqrt(x.numerator*scale**2//x.denominator)
    return F(k,scale),F(k+1,scale)


def require(p):
    if not p: raise ArithmeticError("insufficient margin")


def truncated_margin(x):
    k=10**6
    i=(x*k).__floor__()
    return f"{i//k}.{i%k:06d}"


def audit():
    d,r=F("2.86"),F(".4")
    c0,c1=root(F(3))
    require(2*c0-1>d-r)
    require((d-r)**2+6*r*r>7)
    # tan 15 degrees = 2-sqrt(3). Check directly, strict.
    q=F(".048")
    require(2*q/(1-q*q)<2-c1)
    require(d*d*(F(1,2)-c1/4)>r*r)
    def bounds(a):
        l,h=root(a*(a+2))
        return c0+l,c1+h
    def cutoff(a):
        if not a:return (1+c0-r)/d
        return c0/d+(2*(1-r)*a+d*d-r*r-3)/(2*d*bounds(a)[1])
    for a,b in [(F("1.2"),F(14)),(F("1.5"),F("6.1")),(F(2),F("3.6")),(F(3),F(3))]:
        u,U=bounds(a)
        v,V=bounds(b)
        gap=(a+b)**2-U**2-V**2+u*v
        require(gap>0)
        print("blocked",a,b,"margin >=",truncated_margin(gap))
    for a,b,q in [(F("1.2"),None,F(".048")),(F("1.5"),F(14),F(".035")),(F(2),F("6.1"),F(".020")),(F(3),F("3.6"),F(0))]:
        w=c1*(1-q*q)
        u=cutoff(a)-(w+2*q)/(2*(1+q*q))
        v=cutoff(b)-(w-2*q)/(2*(1+q*q))
        require(min(u,v)>0)
        print("cell",a,b or "wall",q,"cos margins >=",truncated_margin(u),truncated_margin(v))
    g10=F(4,3)+6/(1+c1)**4
    g19=g10+F(3,81)+6/(2+c1)**4
    require(g10>15/(1+4/c1)**2)
    require(g19>F(3,2))
    print("equilateral",truncated_margin(g10),truncated_margin(g19))
    print("PASS")


if __name__=="__main__":audit()
