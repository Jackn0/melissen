"""Exact scalar and symbolic checks for the three kinds of bipyramid."""
from fractions import Fraction as F
from octa_symbolic import P,E

def constants():
    h=F(27,100);u=F(98,100)
    W=1-h-h*h/5
    assert (1/h-2)**2 < 3
    assert (1-2*h)/3>F(1,7)
    assert 1+2*h<F(25,16)
    assert F(9,2)*9*F(3,20)**2<=1
    lower=u*F(32,45)-1-h/5+(9*W-3)*u*F(3,20)
    assert lower>F(1,8)
    print("PASS moment margin",lower)
    assert 9*F(5,14)>F(16,9)**2
    assert (F(16,9)-1)**2*F(21,16)<1
    assert F(15,14)**25>4
    assert 1+2+7*(1+2*h)<14
    k=F(18,7)
    for b in (F(0),F(1,100)):
        L=(3-b)/2
        factor=27*k**4/(256*L**3)
        assert factor<F(1381,1000)<(1-b)*F(3,2)
        print("PASS phi lower bound",b,"base constant",factor)
    assert k*(F(16,9)-1)==2

class R:
    """Formal rational functions, variables indexed 0..2 with no quotient relations."""
    def __init__(self,x,d=1):
        self.a,self.b=P(x),P(d)
        if not self.b:raise ValueError("zero denominator")
    @staticmethod
    def of(x):return x if type(x) is R else R(x)
    def __mul__(self,x):
        x=R.of(x)
        return R(self.a*x.a,self.b*x.b)
    __rmul__=__mul__
    def __add__(self,x):
        x=R.of(x)
        return R(self.a*x.b+self.b*x.a,self.b*x.b)
    __radd__=__add__
    def __neg__(self):return R(-self.a,self.b)
    def __sub__(self,x):return self+-R.of(x)
    def __rsub__(self,x):return R.of(x)+-self
    def __truediv__(self,x):
        x=R.of(x)
        return R(self.a*x.b,self.b*x.a)
    def __rtruediv__(self,x):return R.of(x)/self
    def __eq__(self,x):
        x=R.of(x)
        return self.a*x.b==self.b*x.a

def angles():
    h,t,f=[R({E[i]:1}) for i in range(3)]
    s=(1-h*h)/(1+h*h);c=2*h/(1+h*h)
    S=2*t/(1+t*t);C=(1-t*t)/(1+t*t)
    H=2*t*h/(t*t+h*h);G=(h*h-t*t)/(h*h+t*t)
    assert H==c*S/(1-s*C)
    assert G==(C-s)/(1-s*C)
    hp=(1/C-s)/c
    assert hp==S/(C*H)
    assert c/s+2*(S/C)*(S/C)/(2*s*c)-hp*hp*c/s==2*hp
    assert c/s+2*(S/C)*(S/C)*(c*c-s*s)/(2*s*c)-hp*hp*c/s==2*S/(C*C)*G/H
    q=1/(1+(1-f)*(S/C)*(S/C))
    assert q*hp*hp/(h*h)==(1-s*C)*(1-s*C)/((1-s)*(1-s)*(1-f*S*S))
    print("PASS triangular endpoint phases and scaling")
    a=c*C/(1+s*C);q=a*a
    u=2*h*t/(1+h*h*t*t);v=(1-h*h*t*t)/(1+h*h*t*t)
    assert u==a*S/C and v==(s+C)/(1+s*C)
    assert (1-q)*c/s-2*q*(S/C)*(S/C)/(2*s*c)==2*a
    assert (1-q)*c/s-2*q*(S/C)*(S/C)*(c*c-s*s)/(2*s*c)==2*q*S/(C*C)*v/u
    assert a*hp/(h*h)==(1/C-s)*(1+s)/((1-s)*(1/C+s))
    print("PASS wedge endpoint and identity chi_B = 2 atan(h tan(delta/2))")

if __name__=='__main__':constants();angles()
