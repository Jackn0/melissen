import numpy as np, math
def s(c):return 1/math.hypot(c,1)
def q(c):return (1-s(c))/(1+s(c))
def cost(c,r):
    n=np.ceil(np.log(np.maximum(1,r/p))/math.log(1/q(c)))
    return r*r*(1-q(c)**(2*n))/(1-q(c)**2)-n*p*p
def ceilcont(c,r):
    return ((1-r*r)+2*p*p*np.log(r))/(1-q(c)**2)
def weak(c,r):
    return np.maximum(((1-r*r)+2*p*p*np.log(r))/(1-q(c)**2), (1-r*r))
def opt(L,c,m,opt):
    d=L-c
    e=L/(c*d-1)
    H=2+2*e/L
    rr=H/2-p+p*p/(2*H)
    U=(m*p-(1-p)*e)
    y=np.linspace(p,1,500)
    y=np.minimum(y,1-(2*p-(1-p)*e)/c)
    x=np.minimum(1-(U-c*(1-y))/d,1-(2*p-(1-p)*e)/d)
    valid=(y>=p)&(x>=p)
    if not valid.any():return (999,)
    x,y=x[valid],y[valid]
    if opt==0:
       crit=cost(c,1)-cost(c,y)+cost(d,1)-cost(d,x)
    else:
       crit=weak(c,y)+weak(d,x)
    i=crit.argmin()
    return (float(crit[i]-1+p*p-(m-2)*(rr**2-p*p)),L,c,m,x[i],y[i],H,rr)
if __name__=='__main__':
 for p in [.48,.49,.5,.51,.52,.53]:
  for method in (0,1):
    for m in [11,12,16,24,50]:
       res=min(opt(L,b,m,method) for L in np.geomspace((m-1)*2/math.log(1/p)-1,(m-1)*8/math.log(1/p),10) for b in np.geomspace(1+1/L,L/2,32))
       print(p,method,tuple(round(float(q),4) for q in res))
