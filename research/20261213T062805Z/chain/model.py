import numpy as np, math
from math import sqrt
p=.5
def D(r):
    dp=.2015-.4*(p-.5)
    return dp+((1-p*p)/2-dp)*(r-p)/(1-p)
def link(r):return p+.828*(r-p)
def run(L,b,h):
    a=L-b;e=L/(a*b-1)
    w=e*(1-p)
    H=2+2*e/L; F=H/2-p+p*p/(2*H)
    r0=lambda a:max(p,p*(1+.866*a/math.hypot(a,1))-2/math.hypot(a,1))
    x=np.linspace(r0(a),1,25)[:,None]
    y=np.linspace(r0(b),1,25)[None,:]
    guard=lambda a:2+math.hypot(a,1)-a+1/math.hypot(a,1)
    U=2*np.sqrt(p*x)-w;V=2*np.sqrt(p*y)-w
    m=link(x)+link(y)+h*link(F)-w
    ux=a*(1-x)
    vy=b*(1-y)
    # lower bounds but not using x from a.
    qx=guard(a)*(1-x); qy=guard(b)*(1-y)
    DX=D(x);DY=D(y)
    # UA+UB>=m; UA>=U, UB>=V; UB=vy.
    D0=np.minimum(DX,DY)
    raw=DX*qx+DY*qy - (1-p*p)-h*(F*F-p*p)
    crit=raw+np.maximum(DX*m+(DY-DX)*vy,D0*m+(DX-D0)*U+(DY-D0)*V)
    crit[vy.repeat(25,0)<V.repeat(25,0)]=1e3
    i,j=np.unravel_index(crit.argmin(),crit.shape)
    return (crit[i,j],L,b,h,x[i,0],y[0,j],e,F)
if __name__=='__main__':
 for p in np.linspace(.50,.57,8):
   for h in range(1,5):
    res=min(run(L,b,h) for L in [22,24,27,30,40,60,120] for b in np.geomspace(1+1/L,L/2,40))
    print(round(p,3),tuple(round(float(x),4) for x in res))
