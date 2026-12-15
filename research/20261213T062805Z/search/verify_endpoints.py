"""Exact endpoint bounds for CUSP_THREE.md using the standard library."""
from fractions import Fraction as F
q,w=F(1442,1000),F(1414,1000)
assert q**3<3 and w**2<2
for h in [F(0),F(1,3)]:
    b=2*(3-q)**3/3/(2+(6*w-8)*h)**2 + 1/(F(5,3)+(2*w-F(10,3))*h)**2
    assert b<F(991,1000)
    print('h =',h,'upper =',b)
