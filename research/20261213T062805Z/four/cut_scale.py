"""Rational verification of scale and patch constants."""
from fractions import Fraction as F
from math import isqrt
def fp(x):
    # floor of x**(-6/5) on a 1e-7 grid
    a=0;b=10**7
    while b>a+1:
        m=(a+b)//2
        if F(m,10**7)**5*x**6<=1:a=m
        else:b=m
    return F(a,10**7)
assert 3*fp(F(249,100))>1
assert (F(33,25)*F(2,3)*100)**5>4**16 # (33/25)*4**(-16/5) > .015
a=F(49,100);v=F(3,2)*(a*a+6*a-3)
assert 3*fp(F(2504,1000))+F(15,1000)*v>1
nodes=[504,520,550,600,680,800,1000]
for i,j in zip(nodes,nodes[1:]):
    a,b=F(i,1000),F(j,1000)
    t=2*a-1
    r=F(isqrt((t*10**14).numerator//(t*10**14).denominator),10**7)
    assert r*r<=t
    d=2+a/2-3*r/2
    y=(3*(2+b)-d)/2
    assert 1<=d<2+a<y
    g=fp(d)+2*fp(y)
    assert g>1
    print('s',a,b,'d_max',d,'branch sum lower',g)
assert F(8,7)**5<2 and 16**6<32**5
assert F(142,100)**2>2 and F(8*142*22,100*7)*2+F(8*22,7)*2<128
assert 40*128*(2+31+7*16)<10**6
assert 96*32*8*10**6*12<10**12
assert F(1,6)-F(1,13)>F(1,12)
print('PASS')
