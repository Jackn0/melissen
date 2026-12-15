"""Independent hand-derivative certificate for the 1/4 threshold in every wedge."""
import flat_again as lib
from strip_again import Q,I,sweep,rational,ONE
from fractions import Fraction as F

def run():
    assert F(87,113)<F(77,100)
    assert (F(5,4)**2-(F(3,4)/F(4,5))**2)>F(4,5)**2
    assert F(3,8)-F(9,8)/F(314,100)>F(16,1000)
    assert F(1,4)-F(407,1600)+F(4,5)/64+F(9,25)*(F(16,1000)-F(1,50)/F(4,5))>0
    lib.K=rational(407,1600)
    lib.B=rational(1,100)
    lib.WIDTH=ONE
    for k in range(3):
        sweep((I(0,-(-3*Q//5)),I(Q//2,Q)),lambda z:lib.wallcheck(z,k),f'wall {k}')
    lo=0
    for hi,d0,d1 in [(13,22,22),(20,20,50),(30,30,80),(40,40,110),(50,70,150),(60,100,150)]:
        s=F(hi,100)
        # Independent positive power series remainder, all terms after k=8.
        up=2*(sum(s**(2*i+1)/(2*i+1) for i in range(9))+s**19/(19*(1-s*s)))
        assert up<4 and up<64*F(d0+d1,10000)
        U=F(100-lo,100+lo);M=min(F(77,100),U)
        lib.SECOND=rational(M.numerator,M.denominator)
        for u,d in [(F(1),d0),(U,d1)]:
            lib.FIRST=rational(u.numerator,u.denominator)
            lib.C=rational(1,32)-rational(d,10000)
            sweep((I(Q//4,Q),)*2,lib.tricheck,f's={lo}..{hi}% max={u} second={M} slack={d}/10000')
        lo=hi

if __name__=='__main__':run()
