"""Second exact proof of the 48% chain comparison.

Independently combine endpoint charges by minimizing a two-variable linear
objective. All decisions use fractions, including the directed square roots.
"""
from fractions import Fraction as F
from math import isqrt, factorial
from itertools import product
from collections import Counter
from functools import lru_cache
import sys

Q=1<<48
ZERO=F(0)
ONE=F(1)
P=F(12,25)


def demand(ok,reason):
    if not ok:raise ArithmeticError(reason)


@lru_cache(maxsize=50000)
def sqrt_down(x):
    return F(isqrt((x.numerator<<96)//x.denominator),Q)


def sqrt_up(x):
    return sqrt_down(x)+F(1,Q)


def wedge_endpoints():
    # Work in numerator units on a common grid for x,y,z.
    vs=((20,30,0),(20,0,0),(31,19,28),(31,-19,0),(50,0,50))
    for (p,y,z),(q,v,w),(k,l) in product(vs,vs,((1,1),(13,12))):
        dx=l*z+k*w
        dy=l*y-k*v
        rr=l*p+k*q
        demand((rr*rr-dx*dx)*624>=dy*dy*625,"wedge norm")
        demand(0<=z<=p,"invalid interval")
    for r,gain in ((20,0),(31,14),(50,50)):
        difference=gain*50*25*25+(50-gain)*50*4*25-r*r*25*25-29*gain*(50-gain)
        demand(difference>=0,"wedge breakpoint")
    demand(14<2*11 and 36<2*19 and 4*29<625,"wedge concavity")
    demand(F(37,25)**2-F(13,25)**2/(1-F(13,37)**2)>F(16,9),"gap")
    demand(-6+F(200,25)-F(111,25**2)+F(100,25**3)>0 and 200-222*F(13,37)>0,
           "axis inequality")
    print("PASS wedge and wall endpoints",flush=True)


@lru_cache(maxsize=20000)
def mean_lower(radius,p):
    # Integrate (t-p^2/t)/2. Three explicit terms and a geometric bound.
    v=(1-radius)/(1+radius)
    poly=1+v*v/3+v**4/5+v**6/(7*(1-v*v))
    return (1+radius)/4-p*p*poly/(1+radius)


def endpoint(radius,angle):
    return max(radius,radius+(sqrt_down(F(3))*radius/2-2*angle)/sqrt_up(1+angle**2))


def one_box(box,h,L):
    ((p,P1),(d,D),(x,X),(y,Y))=box
    # Lower bound on a=cot(A/2), independent of possible values in the box.
    a=max(1/D,L/2)
    if d:a=max(a,L-1/d)
    w=1/a
    e=(w+D)/(1-w*D)
    if d:e=min(e,1/d)
    # At an endpoint U_A=a(1-x)>=2sqrt(xp)-U_C. If x is close to
    # one, a must be very large, improving both H and U_C.
    temp=max(x,endpoint(p,w))
    if temp>X:return 'end'
    gap=2*sqrt_down(p*temp)-e*(1-p)
    if gap>0:
        if temp>=1:return 'end'
        a=max(a,gap/(1-temp))
        w=1/a
        e=min(e,(w+D)/(1-w*D))
    # H=2/(1-wd) and H=2+2e/L_actual.
    H=min(2/(1-w*D),2+2*e/L)
    r=(H-p)**2/(2*H)
    if r<=p:return 'width'
    x,y=max(x,endpoint(p,w)),max(y,endpoint(p,D))
    if h<5:
        x,y=max(x,1-h*w),max(y,1-h*D)
    if x>X or y>Y:return 'end'
    c=e*(1-p)
    ua=max(a*(1-X), 2*sqrt_down(p*x)-c)
    ub=max((1-Y)/D, 2*sqrt_down(p*y)-c)
    ubmax=(1-y)/d if d else None
    if h<5:
        if ua>h:return 'a'
        ubmax=min(ubmax,h) if d else F(h)
    if ubmax is not None and ub>ubmax:return 'b'
    # Lower affine bound l(t) uses t>=p, including r.
    q=sqrt_down(p)
    def ell(z):return p+2*q*(z-p)/(1+q)
    base=ell(x)+ell(y)-c
    W=r*r-p*p
    A=mean_lower(x,P1)
    B=mean_lower(y,P1)
    demand(0<A<F(1,2) and 0<B<F(1,2),"mean bounds")
    z=sqrt_up(1+d*d)
    left=2*A*(1-X)
    right=B*(1-Y)*(2+d/z+d/(1+z))
    cost=1-p*p
    # For a unit of the common constraint ua+ub>=..., dual-pricing it
    # at the lower rate leaves one nonnegative term for the dearer endpoint.
    def total(rate):
        net=rate*ell(r)-W
        return None if net<0 else rate*base+h*net
    t=total(min(A,B))
    if t is not None and t+left+right+max(0,A-B)*ua+max(0,B-A)*ub>cost:
        return 'lower'
    # Price it at A, using ubmax and exact chord lengths on the B side.
    t=total(A)
    if t is not None and ubmax is not None:
        right_sum=right+(B-A)*(ubmax if A>=B else ub)
        q=1/(sqrt_up(1+D*D)+D)**4
        independent=sum(max(0,q**j-P1*P1-max(0,q**j*Y*Y-P1*P1)) for j in range(5))
        if t+left+max(right_sum, independent-A*ubmax)>cost:
            return 'upper'
    return None


def run(h,L):
    initial=((P,F(3,5)),(ZERO,ONE),(P,ONE),(P,ONE))
    pending=[(initial,0)]
    stats=Counter()
    max_depth=0
    while pending:
        box,depth=pending.pop()
        max_depth=max(max_depth,depth)
        flag=one_box(box,h,L)
        if flag:
            stats[flag]+=1
            continue
        if depth>80:raise ValueError((h,L,box))
        stats['split']+=1
        i=max(range(4),key=lambda j:(box[j][1]-box[j][0])*(6,1,1,1)[j])
        a,b=box[i]
        c=(a+b)/2
        for cut in ((a,c),(c,b)):
            pending.append((box[:i]+(cut,)+box[i+1:],depth+1))
    demand(sum(stats.values())==2*stats['split']+1,"cover")
    print("PASS",h,"L >=",L,dict(stats),"depth",max_depth,flush=True)


if __name__=="__main__":
    wedge_endpoints()
    demand(sum(F(367,500)**n/factorial(n) for n in range(9))>F(25,12),"log estimate")
    for arg in (sys.argv[1:] or ["21"]):
        for h in range(1,6):
            run(h,F(arg))
