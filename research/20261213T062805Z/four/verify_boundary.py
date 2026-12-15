"""Auxiliary rational inequalities for BOUNDARY.md, no third-party libraries."""
from fractions import Fraction as F

def check():
    C,D=F(12,5),F(31,20)
    K=F(101,100)
    assert F(5,2)/K**3 >= C and 2-F(1,2)/K**3 <= D
    assert D*D/(2*C) <= F(51,100)
    assert K*F(3,2)**2 < (C/D)**2
    def primitive(u):
        return 2/K**2*(-C/5/(1+u)**5+D/4/(1+u)**4)
    pos=primitive(F(1,2))-primitive(F(1,10))
    neg=F(51,100)*F(5,12)/(C/D-F(1,10))**3
    print('t<=1/10: positive bound',pos,'negative bound',neg)
    assert pos>F(9,100) and neg<F(8,100)
    for l,h in [(10,14),(14,18),(18,24),(24,32),(32,50)]:
        a,b=F(l,100),F(h,100)
        sig=1+b*b/2
        bound=-2/(9*a*(1+8*a)**3)-1/(18*a)
        for n in range(1,9):
            u=n*b
            den=1+2*u*sig+u*u
            A=max((1+u/sig)/den,F(1,3))
            v=2*(3*A*A-2*A)
            if v<=0:
                bound+=v/(1+n*a)**4
            elif n==1:
                bound+=v/den**2
        print(f't in [{a},{b}]: lower bound',bound*1000//1,'/1000')
        assert bound > -F(3,5)
    print('PASS')

if __name__=='__main__':
    check()
