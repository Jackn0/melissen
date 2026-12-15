"""Independent lower bound for sum of child ratios to power 6/5.
Use tangent expansion for S<=.506 and 1/10000 intervals above .506.
"""
from fractions import Fraction as F
from math import isqrt
D=10**10
def minor(q):
    # Largest z s.t. (z/D)^5 <= q^-6
    a,b=0,D+1
    A=D**5*q.denominator**6
    C=q.numerator**6
    while b-a>1:
       c=(a+b)//2
       if c**5*C<=A:a=c
       else:b=c
    return F(a,D)
def verify():
    value=3*minor(F(249,100))
    assert value>1
    assert F(33,25)**5>4**16*F(15,1000)**5
    n=10000
    for j in range(4900,5060):
       x=F(j,n)
       q=3*minor(2+x+F(1,n))+F(15,1000)*F(3,2)*(x*x+6*x-3)
       value=min(value,q)
       assert q>1
    for j in range(5060,n):
       x=F(j,n)
       root=F(isqrt((2*j-n)*D**2//n),D)
       a=2+(x-3*root)/2
       b=(3*(2+x+F(1,n))-a)/2
       assert 1<=a<=2+x<b
       q=minor(a)+2*minor(b)
       assert q>1
       value=min(value,q)
    assert F(2,1) > F(8,7)**5
    assert 40*128*(2+31+16*7)<10**6
    assert F(22,7)*(16*F(142,100)+8*2)<128
    phi=F(18,7)
    b=F(1,100);L=(3-b)/2
    assert 27*phi**4/(256*L**3)<(1-b)*F(3,2)
    assert 3*(1-b)<3 and phi*(F(16,9)-1)==2
    print("ratios min",value,"square patch and annular integral constants PASS")
if __name__=='__main__':verify()
