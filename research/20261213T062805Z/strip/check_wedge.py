"""Rational verification of endpoint tests in WEDGE.md."""
from fractions import Fraction as F
from itertools import product
s=F(1,25)
a=F(2,5)
b=F(31,50)
w=F(7,25)
v=dict(A=(a,1-a,0),B=(a,0,0),C=(b,1-b,2*w),D=(b,b-1,0),E=(1,0,1))
for i,j in product(v,repeat=2):
    r,y,z=v[i]
    R,Y,Z=v[j]
    for k in (1,(1+s)/(1-s)):
        slack=(r+k*R)**2-(y-k*Y)**2/(1-s*s)-(z+k*Z)**2
        if z<0 or z>r or slack<0:raise ValueError((i,j,k,slack))
        print(i+j,k,slack)
for r,A in ((a,0),(b,w),(1,1)):
    v=A+(1-A)*a*a-r*r-s*A*(1-A)*(1+a*a)
    if v<0:raise ValueError((r,A,v))
    print('area',r,v)
if max(w/(b-a),(1-w)/(1-b))>=2 or s*(1+a*a)*4>=1:raise ValueError('concavity')
print("PASS",a,s)

