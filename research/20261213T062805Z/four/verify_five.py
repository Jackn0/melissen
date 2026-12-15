"""Uniform five-circle bounds for M+2, P+1 and W+1 with exact rational intervals."""
from fractions import Fraction as F
from verify_bounds import root_down,root_up,certify

def top(scores,count):
    return sum(sorted(scores,reverse=True)[:count])

def triangle_lower(ts):
    # Three corner chains and the two wall children of the largest corner.
    t=max(ts)
    return 1+top([x**(4*k) for x in ts for k in range(1,5)]+[(t/(1+t))**4]*2,4)

def M5(t0,t1,u0,u1):
    if t1<u0:return None
    w0=(1-t1*u1)/(t1+u1)
    w1=(1-t0*u0)/(t0+u0)
    if w0>u1:return None
    a=(1+t1)/((1+u0)*(1+w0))
    b=(1+u1)/((1+t0)*(1+w0))
    c=(1+w1)/((1+t0)*(1+u0))
    upper=a*a*(1+t1**4)+b*b+c*c+max((a/4)**2,(b*u1*u1)**2,(a*t1**4)**2)
    return triangle_lower((t0,u0,w0))-upper

def P5(d0,d1,v0,v1):
    if d0+v0>=1: return None
    M0,M1=1-d1*d1,1-d0*d0
    K0,K1=M0+v0*v0,M1+v1*v1
    z0,z1=v0/(2-v0),v1/(2-v1)
    s0=[z0*(1+d0)/(1-d0),z0*(1-d1)/(1+d1),M0/(v1*(2-v0)*K1)]
    if max(s0)>=1: return None
    s1=[min(F(1),y) for y in (z1*(1+d1)/(1-d1),z1*(1-d0)/(1+d0),
         M1/(v0*(2-v1)*K0),M1*z1/K0)]
    p0,p1=2/((2-v0)*root_up(K1)),2/((2-v1)*root_down(K0))
    ell0=[p0*w for w in (v0+d0,v0-d1,1-v1)]
    ell1=[p1*w for w in (v1+d1,v1-d0,1-v0)]
    ts0=[e/(1-r+root_up((1-r)**2+e*e)) for r,e in zip(s0,ell0)]
    ts1=[min(F(1),e/(1-r+root_down((1-r)**2+e*e))) for r,e in zip(s1,ell1)]
    upper=sum(y*y for y in s1)+max(max(s1)**2/F(16),max((t*t*r)**2 for t,r in zip(ts1,s1)))
    return triangle_lower(ts0)-upper

def W5(t0,t1):
    if t0==0 and t1==1: return F(0)
    lo=(1+t0)/(1-t0+root_up(1+t1*t1))
    hi=(1+t1)/(1-t1+root_down(1+t0*t0))
    den=1-t1*t1+t0*lo
    # All radii in the W gap divided by t^2.
    x=hi**2/den**2
    y=1/den**2
    upper=x*x+2*y*y+max(x*x*t1**4,1/(den+t0)**4)
    q=t0*t0
    h=1/(1+t1)**2
    j=1/(1+2*t1)**2
    lower=1+top([r*r for r in [q,q*q,q**3,h,h,j,j]],3)
    return lower-upper

if __name__=="__main__":
    certify(M5,(F(1,2),F(1),F(1,3),F(1)))
    certify(P5,(F(0),F(1,2),F(1,2),F(1)))
    certify(W5,(F(0),F(1)))
