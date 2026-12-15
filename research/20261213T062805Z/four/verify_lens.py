"""Möbius gap certificates. Run Python 3. See GAPS.md."""
from fractions import Fraction as F
from verify_bounds import certify, root_down, root_up

def circle_gap(b0,b1,c0,c1):
    # Exterior bends (1,b,c), 1 >= b >= c >= 0.
    if c0>b1: return None
    s0=root_down(b0+c0+b0*c0)
    s1=root_up(b1+c1+b1*c1)
    Z=root_down(F(2))*s0
    L0=(1+2*b0+2*c0+2*Z, 2+b0+2*c0+2*Z, 2+2*b0+c0+2*Z)
    K1=1+b1+c1+2*s1
    G1=(1+4*b1+4*c1+4*s1,4+b1+4*c1+4*s1,4+4*b1+c1+4*s1)
    return 1/K1**2+F(2,3)*sum(1/i**2 for i in G1)-sum(1/i**2 for i in L0)

if __name__=="__main__":
    certify(circle_gap,(F(0),F(1),F(0),F(1)))
