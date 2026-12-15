"""Small dyadic interval arithmetic + two forward derivatives."""
from math import isqrt
from functools import lru_cache
Q=1<<52

class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):
        self.l=l
        self.h=l if h is None else h
        if self.l>self.h:raise ArithmeticError("reversed")
    def __add__(a,b):return I(a.l+b.l,a.h+b.h)
    def __sub__(a,b):return I(a.l-b.h,a.h-b.l)
    def __neg__(a):return I(-a.h,-a.l)
    def __mul__(a,b):
        v=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(v)//Q,-(-max(v)//Q))
    def reciprocal(a):
        if a.l<=0:raise ArithmeticError('positive interval required')
        return I(Q*Q//a.h,-(-Q*Q//a.l))
    def __truediv__(a,b):return a*b.reciprocal()
    def times(a,k):
        if k<0:return -a.times(-k)
        return I(a.l*k,a.h*k)
    def sqrt(a):
        if a.l<0:raise ArithmeticError('negative radical')
        return I(isqrt(a.l*Q),isqrt(a.h*Q)+1)
    def __repr__(a):return f'[{a.l/Q},{a.h/Q}]'

zero=I(0)
one=I(Q)

@lru_cache(200000)
def angle(n):
    # Point interval for atan(n/Q). Two angle halvings yield z < tan(pi/8).
    if n<0:return -angle(-n)
    z=I(n)
    for _ in range(2):z=z/(one+(z*z+one).sqrt())
    if z.h*5>=Q*3:raise ArithmeticError('series')
    s=z
    w=z*z
    k=1
    while True:
        z=-z*w
        k+=2
        q=I(z.l//k,-(-z.h//k))
        if max(abs(q.l),abs(q.h))<=3:
            return (s+I(-3,3)).times(4)
        s=s+q
        if k>160:raise ArithmeticError('series limit')

class Jet:
    __slots__=('r','x','y')
    def __init__(self,r,x=zero,y=zero):
        self.r=r;self.x=x;self.y=y
    def __add__(a,b):
        if type(b)==int:b=const(b)
        return Jet(a.r+b.r,a.x+b.x,a.y+b.y)
    __radd__=__add__
    def __sub__(a,b):
        if type(b)==int:b=const(b)
        return Jet(a.r-b.r,a.x-b.x,a.y-b.y)
    def __rsub__(a,b):return const(b)-a
    def __mul__(a,b):
        if type(b)==int:return Jet(a.r.times(b),a.x.times(b),a.y.times(b))
        return Jet(a.r*b.r,a.r*b.x+a.x*b.r,a.r*b.y+a.y*b.r)
    __rmul__=__mul__
    def __truediv__(a,b):
        if type(b)==int:b=const(b)
        inv=b.r.reciprocal()
        r=a.r*inv
        return Jet(r,(a.x-r*b.x)*inv,(a.y-r*b.y)*inv)
    def __rtruediv__(a,b):return const(b)/a
    def sqrt(a):
        t=a.r.sqrt()
        inv=t.times(2).reciprocal()
        return Jet(t,a.x*inv,a.y*inv)
    def atan(a):
        t=I(angle(a.r.l).l,angle(a.r.h).h)
        inv=(one+a.r*a.r).reciprocal()
        return Jet(t,a.x*inv,a.y*inv)

@lru_cache(None)
def const(a,b=1):
    return Jet(I(Q*a//b,-(-Q*a//b)))

PI=const(1).atan()*4

