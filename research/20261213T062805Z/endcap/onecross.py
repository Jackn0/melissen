import numpy as np
from math import *
def shape(w,d):
    e=(w+d)/(1-w*d)
    b=1/d
    A=atan(w)
    s=sin(A)
    Lam=2*asinh(w)
    q=exp(-2*asinh(d))
    c=cos(A)
    a=((1+s*s)/4-s*A/pi)/c
    return b,e,s,Lam,q,a
def top(w,d,p=.26,k=.254375,bc=.03,size=100):
    b,e,s,Lam,q,a=shape(w,d)
    H=2/(1-w*d)
    cap=H/2-p+p*p/(2*H)
    B=atan(b)/pi
    C=atan(e)/pi
    y=np.linspace(p,1,size)[:,None];z=np.linspace(p,min(.65,cap),size)[None,:]
    score=(k*b-B)*(1-y*y)+(k*e-C)*(1-z*z)
    D=b*(1-y);E=e*(1-z)
    l=D+E
    mask=(l>=2*np.sqrt(y*z))
    if not np.any(mask):return -1,
    j=(a-k)*(2*l+w*(D*D+E*E))/2-p*p*(np.log1p(w*D)+np.log1p(w*E))/(2*Lam)+s*bc*(y*y+z*z-(1+w*D)**2-(1+w*E)**2)
    GB=sum(max(q**(2*m)-p*p,0) for m in range(1,30))
    R=score+j-GB+p*p*Lam/(4*(1-Lam/3))
    charges=(k-.25+p*p/4)*l
    R-=charges
    R[~mask]=-1.
    r,t=np.unravel_index(R.argmax(),R.shape)
    return float(R[r,t]),d,w,float(y[r,0]),float(z[0,t]),float(l[r,t]),GB
if __name__=='__main__':
 for p in [.25,.26,.28,.30,.35,.4,.45]:
    for w in [1.e-9,.01,.03,.05,.075]:
        print(p,*[tuple(round(x,4) for x in max([top(w,d,p) for d in np.linspace(lo,hi,30) if (w+d)/(1-w*d)<=1/d])) for lo,hi in ((.2,.3),(.30,.55),(.55,.75),(.75,1))])

