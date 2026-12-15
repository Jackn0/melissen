"""Finite changes in disks with a common tangency mesh. Floating diagnostic only."""
import cmath
import math
import random

def face(r):
    a,b,c=r
    h=math.sqrt(a*b*c/sum(r))
    angles=[math.atan(h/v) for v in r]
    z=[0j,complex(a+b),cmath.rect(a+c,2*angles[0])]
    return h,angles,z

def edge(p,q,a,b,P,Q,A,B,rotation):
    return ((P-p).conjugate()*(Q-q)).imag + (b-a)*(A+B)*math.sin(rotation)+(A*A-B*B)*rotation

def test(r,R,phi,shift):
    h,u,p=face(r)
    H,U,P=face(R)
    P=[shift+q*cmath.exp(1j*phi) for q in P]
    th=[phi,phi-2*(U[1]-u[1]),phi+2*(U[0]-u[0])]
    left=0.
    direction=0.
    for i,j in [(0,1),(1,2),(2,0)]:
        left+=edge(p[i],p[j],r[i],r[j],P[i],P[j],R[i],R[j],th[i])
        direction+=h*(R[i]+R[j])*(1-math.cos(th[i]))
    S,T=sum(r),sum(R)
    G=H*T+sum(y*y*(t-w) for y,t,w in zip(R,u,U))-h*T*T/S
    scale=h*(T-S)**2/S
    right=2*(direction+scale+G)
    denom=(S+T+abs(shift))**2
    return abs(right-left)/denom,G/(S+T)**2,(right-2*direction)/denom

def wall(a,b,A,B,x,X):
    h,H=math.sqrt(a*b),math.sqrt(A*B)
    p=complex(x,a)
    q=complex(x+2*h,b)
    P=complex(X,A)
    Q=complex(X+2*H,B)
    # ccw order j->i->wall
    th=cmath.phase((Q-P)/(q-p))
    left=-edge(p,q,a,b,P,Q,A,B,th)-(A-a)*(X-x)+(B-b)*(X+2*H-x-2*h)
    G=h*(a+b)+(H-2*h)*(A+B)+(A*A-B*B)*(math.atan(h/a)-math.atan(H/A))
    right=2*(h*(A+B)*(1-math.cos(th))+G)
    return abs(right-left)/(a+b+A+B+abs(x)+abs(X))**2,G/(a+b+A+B)**2

if __name__=='__main__':
    rng=random.Random(84542)
    vals=lambda n:[2**rng.uniform(-9,9) for _ in range(n)]
    err=0.
    Gmin=1.
    for _ in range(50000):
        e,g,q=test(vals(3),vals(3),rng.uniform(-8,8),complex(*vals(2)))
        ee,gg=wall(*vals(6))
        err=max(err,e,ee)
        Gmin=min(Gmin,g,gg)
    print('triangle and wall pairs per kind',50000,'max normalized absolute error',err,'minimum normalized gap',Gmin)
    assert err<1e-12 and Gmin>-1e-12

