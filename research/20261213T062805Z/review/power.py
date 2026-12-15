"""Rational checks of the constants in POWER.md."""
from fractions import Fraction as F
from ten import require
a=F(63,80); b=2*a-1; C=F(1,25); v=F(45,32); u=4*v/3
L2=(1-C)/(C*b)
require(L2==F(960,23) and F(646,100)**2<L2<F(255,100)**4,'first interval bounds')
require(L2>v**4 and F(646,100)-1/(1-a)>u*(F(255,100)-1/(1-a/2))>0,'first interval')
m=F(841,2000)
require(m**63*v**160<1,'transition')
J=1/(1-a)-4/(3*(1-a/2))+F(1,2)+1/(6*b)
r=12*v**4*(m*J-F(1,2))-2/b
require(r==F(12123847222345,318154735616)>F(38106,1000),'integral')
require(F(157,50)**2/216*b*F(38106,1000)>1,'coefficient')
print("PASS",b,C,r)
