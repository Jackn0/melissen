"""Rational checks for the endpoint constants in search/TFIFTH.md."""
from fractions import Fraction as F
from math import isqrt
from ten import require
def rootupper(x):
    n=10**15
    return F(isqrt((x*n*n).numerator//(x*n*n).denominator)+1,n)
def check():
    for d,k,j in [(214,4,0),(162,5,1),(272,3,None),(135,6,1),(414,2,None)]:
        h=F(d,1000)
        p=rootupper(1+h*h)-h
        q=p*p
        beta=q/(1+p)**2
        require(q**k<F(1,5),'q power')
        require(j is None or beta*q**j<F(1,5),'side power')
        print('PASS',d,k,j,float(q**k),float(beta*q**j) if j is not None else '-')
    for w,d,e in [(214,272,530),(162,414,690)]:
        w,d,e=map(lambda t:F(t,1000),(w,d,e))
        require((w+d)/(1-w*d)<e,'C exclusion')
        require((rootupper(1+e**-2)-1/e)**2<F(1,5),'C exclusion')
    H=F(2097,1000)
    for w,d in [(214,214),(162,272),(135,300)]:
        require(2/(1-F(w*d,10**6))<H,'height')
    require(H/2-F(1,5)+F(1,50)/H<F(86,100),'C radius')
    h=F(3,10)
    require((2-5*h*h)/(1+h*h)/(1+rootupper(F(3)))>F(51,100),'auxiliary')
    # h*gamma >= 1/4-h/2, Lambda >= 2h(1-h^2/6)
    require(4*(1-h*h/6)*(F(1,4)-h/2)*F(49,100)>F(1,16),'derivative')
    # (1+2u)^2-(1+u)(1+1.4u)^2 = .2u - .76u^2 - 1.96u^3
    require(F(1,5)-F(19,25)*h*h-F(49,25)*h**4>=0,'alpha')
    require(2*F(95,100)**3/64+F(3,100)>F(50,157)-F(37,2000)-F(1,4),'concavity')
    print("PASS analytic endpoints")
if __name__=="__main__":check()
