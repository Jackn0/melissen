"""Exact rational interval covering of the non-stacked four-disk types.

No external dependencies.  The only irrational operation is bounded from
above or below by integer square roots.  All decisions are exact.
See FOUR.md for the domains, formulae, and reduction to these checks.
"""
from fractions import Fraction as F
from math import isqrt
from collections import Counter

Q = 2**44

def root_down(x):
    return F(isqrt(x.numerator * Q**2 // x.denominator), Q)

def root_up(x):
    return root_down(x) + F(1,Q)

def corner_gap(t0,t1):
    # Wedge octahedron. Divide both sums of squares by t^4.
    if t0==0 and t1==1: return F(0)
    lo=(1+t0)/(1-t0+root_up(1+t1*t1))
    hi=(1+t1)/(1-t1+root_down(1+t0*t0))
    upper=(2+hi**4)/(1-t1*t1+t0*lo)**4
    h=1/(1+t1)**4
    lower=1+max(2*h, t0**4+h, t0**4+t0**8)
    return lower-upper

def malfatti(t0,t1,u0,u1):
    # t >= u >= v, with tu+uv+vt=1.  Both partials of v are negative.
    if t1<u0: return None
    v0=(1-t1*u1)/(t1+u1)
    v1=(1-t0*u0)/(t0+u0)
    if v0>u1: return None
    a=(1+t1)/((1+u0)*(1+v0))
    b=(1+u1)/((1+t0)*(1+v0))
    c=(1+v1)/((1+t0)*(1+u0))
    upper=a*a*(1+t1**4)+b*b+c*c
    lower=1+t0**4+max(u0**4+v0**4, u0**4+t0**8, t0**8+t0**12)
    return lower-upper

def bipyramid(d0,d1,v0,v1):
    # d >= 0, 1/2 < v < 1, d+v < 1.  All radii divided by R.
    if d0+v0>=1: return None
    M0=1-d1*d1
    M1=1-d0*d0
    K0=M0+v0*v0
    K1=M1+v1*v1
    z0=v0/(2-v0)
    z1=v1/(2-v1)
    a0=z0*(1+d0)/(1-d0)
    b0=z0*(1-d1)/(1+d1)
    c0=M0/(v1*(2-v0)*K1)
    if max(a0,b0,c0)>=1: return None
    a=min(1,z1*(1+d1)/(1-d1))
    b=min(1,z1*(1-d0)/(1+d0))
    c=min(1,M1/(v0*(2-v1)*K0))
    e=min(1,M1*z1/K0)
    upper=a*a+b*b+c*c+e*e
    def gain(r,w):
        # w is a lower bound on the foot deficit U/R.
        return (w/(1-r+root_up((1-r)**2+w*w)))**4
    p=2/((2-v0)*root_up(K1))
    lower=1+gain(a0,p*(v0+d0))+gain(b0,p*(v0-d1))+gain(c0,p*(1-v1))
    return lower-upper

def certify(method, domain):
    count=Counter()
    min_gap=None
    queue=[(domain,0)]
    while queue:
        box,depth=queue.pop()
        gap=method(*box)
        if gap is None:
            count["exterior"]+=1
        elif gap>0:
            count["proved"]+=1
            min_gap=gap if min_gap is None else min(min_gap,gap)
        else:
            if depth>=60:
                raise ValueError(f"unresolved box in {method.__name__}: {box}")
            i=(depth*2)%len(box)
            middle=(box[i]+box[i+1])/2
            queue.append((box[:i]+(middle,)+box[i+1:],depth+1))
            queue.append((box[:i+1]+(middle,)+box[i+2:],depth+1))
            count["split"]+=1
        count["max_depth"]=max(count["max_depth"],depth)
    if min_gap is None or count["split"]+1 != count["proved"]+count["exterior"]:
        raise ArithmeticError("invalid cover")
    print(method.__name__,dict(count), "gap >= %d / 10^12" % (min_gap*10**12//1),flush=True)

if __name__=="__main__":
    certify(corner_gap,(F(0),F(1)))
    certify(malfatti,(F(1,2),F(1),F(1,3),F(1)))
    certify(bipyramid,(F(0),F(1,2),F(1,2),F(1)))
