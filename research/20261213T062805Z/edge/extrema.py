"""Continuous stress test before interval verification. Not a proof."""
from fixed import *
from scipy.optimize import differential_evolution
from math import *
t=1/9
M=(1-t/2)**2
K=lp.quad(t)
zero=[.01708982,-.03800041,-.02316264,-.01190708,-.00971866,-.00808773,
 -.03992776,.01443636,-.01669821,.03507722,-.00697114]
def g(a,b,y,z,x,p):
    A=a+b-1;D=a-b
    u=p[0]+p[1]*D*D+A*(p[2]+p[3]*D*D+A*(p[4]+p[5]*A))
    v=p[6]+p[7]*D*D+A*(p[8]+p[9]*A)
    return x*((y+z)*(u+2*p[10]*(y*y+z*z))+(y-z)*D*v)

def tri(r,anchor,si,cs,p):
    a,b,c=r
    h=sqrt(a*b*c/(a+b+c))
    area=h*(a+b+c)
    G=sum(R*R*atan(h/R) for R in r)/pi
    H=a+c*(a-b)/(a+b)
    V=2*area/(a+b)
    dx=(0,(a+b)*cs,H*cs+V*si)
    dy=(0,(a+b)*si,H*si-V*cs)
    Y=r[anchor]-1-dy[anchor]
    y=[Y+v for v in dy]
    C=min(1-R-abs(z) for R,z in zip(r,y))
    E=K*area+t*t/2-G
    F=E+sum(g(r[i-1],r[i],y[i-1],y[i],dx[i]-dx[i-1],p) for i in range(3))
    return F-1.5*C

def probe(cap,anchor,p,seed):
    def f(u):
        a,b,c,ang=u
        return tri(sorted((a,b,c),reverse=True),anchor,sin(ang),cos(ang),p)
    u=differential_evolution(f,[(1.,1.) if cap else (t,M),(t,M),(t,M),(-pi,pi)],seed=seed,tol=1e-6,maxiter=130,popsize=10)
    return u.fun,tuple(u.x)
if __name__=='__main__':
 for i in (True,False):
    for j in range(3):
        print(i,j,min(probe(i,j,zero,k) for k in [42,51,37]),flush=True)

