"""Endpoint bounds at h -> 0 for W octahedra."""
import sympy as s
from wedge_quarter import bernstein
u=s.Symbol('u')
h=2*u/(1-u*u)
a=1/(1+u)
Y=a*a*(1+h)**2
D=(1+h)**2
K=4*a**4
L=(1+u*u)/(2*(1+u))
assert s.cancel((1+h*L)**2-Y)==0
delta=1-K/(4*Y)
H=s.Rational(1,80)
assert s.cancel(h.subs(u,H/2))>=H
m=1+s.Rational(8,5)*h*h
r=L+h/2+s.Rational(10,27)*h*h
def check(p):
    n,d=s.cancel(p).as_numer_denom()
    if d.subs(u,0)<0:n,d=-n,-d
    print('positive denominator',s.factor(d))
    bernstein(n,u,H/2)
check(delta-s.Rational(285,100)*h)
check(3*h-delta)
check(m-Y*Y*(1+D**-2)/2)
check(2+s.Rational(11,10)*h-2*h*h-4*r*m)
print('PASSED W thin endpoint inequalities')
