"""Rational-polynomial check for the end disk of REPORT.md section 8.
x = cos(delta), a = 1/sqrt(10). Reduce a^2 to 1/10 exactly.
"""
from fractions import Fraction as F

# (cos exponent, a exponent) -> rational coefficient
def add(*terms):
    out = {}
    for p in terms:
        for key, v in p.items():
            out[key] = out.get(key, F(0)) + v
    return {k: v for k, v in out.items() if v}


def scale(c, p):
    return {k: F(c)*v for k, v in p.items()}


def mul(p, q):
    return add(*({(i+j, (e+d)%2): u*v/F(10)**((e+d)//2)}
                 for (i, e), u in p.items() for (j, d), v in q.items()))


def sq(p):
    return mul(p, p)


one = {(0, 0): F(1)}
x = {(1, 0): F(1)}
a = {(0, 1): F(1)}
c = scale(3, a)
# q = 9 x^2 / (8+x^2), r0 = q(1-ax)^2/(x^2 c^2)
# |x0| = 2 q(x-a)/(x^2 c)
# Multiply |x0| + 3 r0 - 3 by (8+x^2)c^2.
residual = add(scale(18, mul(c, add(x, scale(-1, a)))),
               scale(27, sq(add(one, scale(-1, mul(a, x))))),
               scale(-3, mul(add(scale(8, one), sq(x)), sq(c))))
if residual:
    raise ArithmeticError(residual)
print('PASS: exact endpoint identity after reducing a^2 = 1/10')
