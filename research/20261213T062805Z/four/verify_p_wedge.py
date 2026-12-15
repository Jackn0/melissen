"""Two pole choices for a pentagonal bipyramid inside a corner gap.
All arithmetic is rational.  Needing no root isolation follows from testing
only boxes possibly containing a zero of the constraint.
"""
from fractions import Fraction as F
from verify_bounds import certify
from verify_five import top

def fixed(t0,t1,r0,r1):
    a0=1-(1-t0)*r1
    a1=1-(1-t1)*r0
    u0=(1+t1*r0)/(1+t1)
    u1=(1+t0*r1)/(1+t0)
    return a0,a1,u0,u1

def lower(t0,t1):
    q=t0*t0
    h=1/(1+t1)**2
    j=1/(1+2*t1)**2
    return 1+top([r*r for r in [q,q*q,q**3,h,h,j,j]],3)

def P_circle(t0,t1,r0,r1):
    a0,a1,u0,u1=fixed(t0,t1,r0,r1)
    q0=r0*(1+a0)/(1+t1)
    q1=r1*(1+a1)/(1+t0)
    left0=u0*u0*a0*a0
    left1=u1*u1*a1*a1
    right0=(u0*t0*q0)**2+q0*(1+t0*t0*q0)*(a0*a0+q0)
    right1=(u1*t1*q1)**2+q1*(1+t1*t1*q1)*(a1*a1+q1)
    if left0>right1 or right0>left1: return None
    return lower(t0,t1)-(a1**4+2*u1**4+q1*q1)

def P_line(t0,t1,r0,r1):
    a0,a1,u0,u1=fixed(t0,t1,r0,r1)
    v0=(1+t0*a0)/((1+t1)*(1+t1*t1*r1))
    v1=(1+t1*a1)/((1+t0)*(1+t0*t0*r0))
    w0=r0*(1+t0*a0)/(a1*(1+t1)+1-t0)
    w1=r1*(1+t1*a1)/max(1+t0*t0,a0*(1+t0)+1-t1)
    left0=4*(a0*v0*u0)**2
    left1=4*(a1*v1*u1)**2
    right0=4*a0*v0*(u0*w0)**2+w0**4*(a0+v0)**2
    right1=4*a1*v1*(u1*w1)**2+w1**4*(a1+v1)**2
    if left0>right1 or right0>left1: return None
    return lower(t0,t1)-(a1**4+v1**4+u1**4+w1**4)

if __name__=="__main__":
    for method in (P_circle,P_line):
        certify(method,(F(0),F(1),F(0),F(1)))
