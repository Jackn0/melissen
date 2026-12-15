"""Rational endpoint checks in the periodic Fourier argument."""
from fractions import Fraction as Q
from math import factorial as fac

def check(b):
    if not b:raise ValueError("bad bound")
def powcmp(x,r,y):
    return x**r.numerator < y**r.denominator
lo=Q(314159,100000); hi=Q(22,7)
dl=Q(1305,1000);dh=Q(1306,1000)
check(2**(1+dl).numerator>Q(494,100)**(1+dl).denominator)
check(powcmp(Q(2),dh+1,Q(495,100)))
check(powcmp(Q(3),dh+1,Q(127,10)))
check(powcmp(Q(4,3),dh+3,Q(35,10)))
def expgt(x,y):
    check(sum(x**k/fac(k) for k in range(36))>y)
check(Q(1414,1000)**2<2)
expgt(lo*Q(1414,1000),Q(1000,12))
expgt(Q(26),2**36)
L3=1+dh*(dh-1)/(6*lo*Q(1414,1000))
check(Q(127,10)*L3/(1-Q(35,10)*Q(12,1000))<14)
check(9*hi**2/6<15)
eps=Q(1,2**36)
check(Q(1,2)**13/fac(13)<eps)
check(2*Q(2,5)**29/(29*(1-Q(2,5)**2))<eps)
check(16*hi**32/fac(32)<eps)
check(Q(578,1000)**2>Q(1,3))
check(Q(708,1000)**2>Q(1,2))
print("rational estimates passed")
