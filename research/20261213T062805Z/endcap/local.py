import numpy as np
from math import *
def feasible(d,t=.27,k=.254375):
    s=d/hypot(1,d);c=1/hypot(1,d)
    a=((1+s*s)/4-s*atan(d)/pi)/c
    vm=hypot(1,d)-d
    v=np.linspace(sqrt(t),1,1501)
    v=np.unique(np.r_[v,vm-.0000001,vm+.0000001])
    val=[-100,100]
    for eps in [1,-1]:
        x=np.maximum(1-d*v,v*v+d*v) if eps==1 else 1+d*v
        K=2*x-1-v*v
        pp=v/(c*x)
        g=(np.arctan(v)*(1-v**4)+pi*v**4/2)/pi
        bound=2*a*v*x-g+t*t/2*(1-pp)-k*v*K
        den=s*(eps*(1-v**4)-4*d*v*x)
        pos=den>0
        if np.any(pos):val[0]=max(val[0],max(-bound[pos]/den[pos]))
        if np.any(~pos):val[1]=min(val[1],min(-bound[~pos]/den[~pos]))
    return list(map(float,val))
if __name__=='__main__':
    for t in [.25,.26,.27,.28,.3]:
        for d in [.01,.05,.10,.15,.20,.25,.30,.35,.4,.45,.5,.55]:
            print(t,d,*[round(y,6) for y in feasible(d,t)])

