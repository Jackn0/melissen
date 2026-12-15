"""Independent interval audit of FOUR.md. No project-module imports.

A general interval class with fixed dyadic outward rounding is used to
evaluate the displayed formulas, rather than hand-coded radius bounds.
"""
from itertools import product
from math import isqrt
from collections import Counter

Q = 1 << 64


class I:
    __slots__ = ("l","h")

    def __init__(self,l,h=None):
        if h is None:
            self.l = self.h = l*Q
        else:
            self.l,self.h = l,h
        if self.h < self.l:
            raise ArithmeticError("unordered interval")

    def __neg__(self):
        return I(-self.h,-self.l)

    def __add__(self,other):
        v = other if isinstance(other,I) else I(other)
        return I(self.l+v.l,self.h+v.h)

    __radd__ = __add__

    def __sub__(self,other):
        return self+-other

    def __rsub__(self,other):
        return -self+other

    def __mul__(self,other):
        v = other if isinstance(other,I) else I(other)
        t = self.l*v.l, self.l*v.h, self.h*v.l, self.h*v.h
        return I(min(t)//Q,-((-max(t))//Q))

    __rmul__ = __mul__

    def __truediv__(self,other):
        v = other if isinstance(other,I) else I(other)
        if v.l <= 0:
            raise ZeroDivisionError
        lower = self.l*Q//(v.h if self.l>=0 else v.l)
        upper = -((-self.h*Q)//(v.l if self.h>=0 else v.h))
        return I(lower,upper)

    def __rtruediv__(self,other):
        return I(other)/self

    def __pow__(self,n):
        if n == 0:
            return I(1)
        if n == 1:
            return self
        if n%2:
            return self*(self**(n-1))
        a = self**(n//2)
        t = a*a
        return I(max(0,t.l),t.h)

    def sqrt(self):
        if self.h<0:
            raise ArithmeticError("empty square root")
        return I(isqrt(max(0,self.l)*Q),isqrt(self.h*Q)+1)


def max_interval(*items):
    return I(max(a.l for a in items),max(a.h for a in items))


def M(t,u):
    v = (1-t*u)/(t+u)
    if t.h < u.l or u.h < v.l:
        return None
    a = (1+t)/((1+u)*(1+v))
    b = (1+u)/((1+t)*(1+v))
    c = (1+v)/((1+u)*(1+t))
    return 1+t**4+max_interval(u**4+v**4,u**4+t**8,t**8+t**12) - (
        a**2+b**2+c**2+(a*t*t)**2)


def W(t):
    # Use an alternative expression with a single square root.
    z = (1+t)/(1-t+(1+t**2).sqrt())
    y = 1/(1-t**2+t*z)
    gain = 1/(1+t)**4
    return 1+max_interval(2*gain,gain+t**4,t**4+t**8)-(2+z**4)*y**4


def P(d,v):
    if d.l+v.l>=Q:
        return None
    M = 1-d**2
    K = M+v**2
    R = M*(2-v)/v
    # Compute the original radii before dividing by R.
    a,b = (1+d)**2,(1-d)**2
    p = M**2/K
    c = p/(v*v)
    rs = [r/R for r in (a,b,c,p)]
    if any(r.l>=Q for r in rs):
        return None
    radii = [I(r.l,min(Q,r.h)) for r in rs]
    candidate = sum(r**2 for r in radii)
    t = []
    for w,r in zip((v+d,v-d,1-v),radii):
        # tan((pi-angle)/4) is increasing in the two arguments r and u.
        u = 2*c.sqrt()*w/R
        x = I(u.l,u.l)
        y = I(Q-r.l,Q-r.l)
        t.append(x/(y+(x*x+y*y).sqrt()))
    return 1+sum(z**4 for z in t)-candidate


def sweep(f,initial):
    pending = [(initial,0)]
    stats = Counter()
    margin = Q*10000
    while pending:
        box,level = pending.pop()
        stats["depth"] = max(stats["depth"],level)
        try:
            gap = f(*box)
        except ZeroDivisionError:
            gap = I(0)
        if gap is None:
            stats["omitted"] += 1
        elif gap.l > 0:
            stats["passed"] += 1
            margin = min(margin,gap.l)
        else:
            j = max(range(len(box)), key=lambda i:box[i].h-box[i].l)
            a,b = box[j].l,box[j].h
            c = (a+b)//2
            if not (a<c<b and level<80):
                raise ArithmeticError(f"no bound in {f.__name__} {[(x.l,x.h) for x in box]}")
            pending.extend((box[:j]+(t,)+box[j+1:],level+1) for t in (I(a,c),I(c,b)))
            stats["split"] += 1
    if stats["passed"]+stats["omitted"] != stats["split"]+1:
        raise ArithmeticError("invalid cover")
    print("PASS",f.__name__,dict(stats),"margin >=",margin*10**12//Q,"/ 10^12",flush=True)


def identity():
    """Both cleared identities have degrees <=9 in d and in v."""
    for d,v in product(range(10),repeat=2):
        M = 1-d*d
        K = M+v*v
        den = v*v*K
        num = M*v*(2-v)*K
        w = (v+d,v-d,1-v)
        D = [num-den*(1+d)**2,num-den*(1-d)**2,num-M**2]
        # F(R*) * den^2 and F'(R*) * den, both independent of divisions.
        f = sum(w[j]*D[j-1]*D[j-2] for j in range(3))-4*M*M*den*w[0]*w[1]*w[2]
        df = sum(w[j]*(D[j-1]+D[j-2]) for j in range(3))-2*M*v*(1+(1-v*v)*(v*v-d*d))
        if f or df:
            raise ArithmeticError((d,v,f,df))
    print("PASS P root and derivative polynomial identities, 10 x 10 exact grid",flush=True)


if __name__=="__main__":
    identity()
    sweep(M,(I(Q//2,Q),I(Q//3,Q)))
    sweep(W,(I(0,Q),))
    sweep(P,(I(0,Q//2),I(Q//2,Q)))
