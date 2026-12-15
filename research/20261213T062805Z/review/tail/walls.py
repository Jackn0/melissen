"""Rational lower bound for two endpoint charges in an irreducible wall graph."""
from fractions import Fraction as F

def p(x):
    if not x:return F(0)
    # atan(x) <= x-x^3/3+x^5/5-x^7/7+x^9/9
    # atan(1/x) <= 11/7 -x + x^3/3 - x^5/5+x^7/7
    return (x**3/3-x**5/5+x**7/7-x**9/9
            +x**4*(1/x-F(11,7)+x-x**3/3+x**5/5-x**7/7-F(1,10)))

def main():
    # B(1/2)=5/8-15 atan(1/2)/16-pi/32
    low=F(1,2)-F(1,24)+F(1,160)-F(1,896)
    if not F(5,8)-F(15,16)*low-F(3,32)<F(1,10):
        raise ArithmeticError('endpoint')
    n=1000
    worst=min(p(F(n-j-1,2*n))+p(F(j,n+j)) for j in range(n))
    print("min lower, in units 1e-9",worst*10**9//1)
    if not worst>F(9,200):
        raise ArithmeticError("charge bound")
    print("PASS combined lower bound > 9/200 in 1000 rational intervals")


if __name__=="__main__":main()
