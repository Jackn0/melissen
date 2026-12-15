"""Rational certificate, octahedral W, t >= 1/4 (unit first greedy disk)."""
from fractions import Fraction as F
from math import comb
import sympy as s
def bernstein(p,x,r):
    p=s.Poly(s.expand(p.subs(x,r*x)),x)
    n=p.degree()
    b=[sum(p.nth(j)*s.Rational(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)]
    assert min(b)>=0
    print('nonnegative Bernstein',len(b),'first positive',next(i for i,c in enumerate(b) if c>0))
def small():
    h=s.Symbol('h')
    for m,k in [(s.Rational(13,10),s.Rational(44,100)),(s.Integer(2),s.Integer(0))]:
       A=(m+h*(s.Rational(1,2)-h/4))**4;B=(m+h)**4
       bernstein(2*(A-m**4)*B-(1+k*h)*(B-m**4)*A,h,s.Rational(1,50))
    assert F(44,100)*(1-F(10,13)**4)>F(50,15)*(F(101,100)**8-1)
def h(u):return 2*u/(1-u*u)
def box(u,v):
    a,b=h(u),h(v)
    l=(1+u*u)/(2*(1+v))
    d=(1-v*v)**4*(2+(1+u)**2)*(4+(1+u)**4)
    e=16*(1-u*u+2*v)*((1-u*u)**2+4*v*v)
    omega=d/e
    E=min(1-omega,((1+v)**8-1)/15)
    def D(i):
       return (1+i*b)**-4+(1+(i+1)*b)**-4-2*(1+(i+l)*a)**-4
    if a>=F(11,20):
       return D(1)>=0 and D(0)>=E*F(15,16)
    m=1//a
    # Bound the cumulative weighted loss of the first m+1 side disks.
    return sum(D(i) for i in range(m+1))>=E*(1-(1+(m+1)*b)**-4)
def rec(u,v,n=0):
    if box(u,v):return 1,n
    assert n<=21,(u,v)
    m=(u+v)/2
    a,b=rec(u,m,n+1);c,d=rec(m,v,n+1)
    return a+c,max(b,d)
if __name__=='__main__':
    small()
    assert h(F(1,101))<F(1,50) and h(F(5,12))>1
    print("passed W t>=1/4, boxes and depth",*rec(F(1,101),F(5,12)))
