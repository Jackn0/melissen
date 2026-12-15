"""Exact pairwise inequalities for the two intervals in STRIP.md."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
t=F(19,50)
b=1-t
w=(b*b-t*t)/(1-t*t)
v=dict(A=(t,b,0),B=(t,0,0),C=(b,t,2*w),D=(b,-t,0),E=(1,0,1))
for i,j in combinations_with_replacement(v,2):
    r,y,z=v[i]
    R,Y,Z=v[j]
    slack=(r+R)**2-(y-Y)**2-(z+Z)**2
    if z<0 or z>r or slack<0:raise ValueError((i,j,slack))
    print(i+j,slack)
print("PASS",t)

