"""Testing wall-calibrated horizontal edge potentials against strip triples."""
from math import sqrt,atan,cos,sin,pi
from project import H
def area(a,b):return (a+b)*sqrt(a*b)
def beta(t):return H(t,1,1)/2
def phi(t,a,b):
    s=a+b
    if s==2:return t*t/4
    return (H(t,a,b)-beta(t)*area(a,b))/(2*sqrt(a*b)*(2-s))
def g(t,a,b,c,angle):
    # clockwise triple
    r=(a,b,c)
    h=sqrt(a*b*c/(a+b+c))
    x=(0,(a+b)*cos(angle),(a+c)*cos(angle-2*atan(h/a)))
    y=(0,(a+b)*sin(angle),(a+c)*sin(angle-2*atan(h/a)))
    low=max(R-1-Y for R,Y in zip(r,y))
    hi=min(1-R-Y for R,Y in zip(r,y))
    if hi<low-1e-9:return (100,0)
    bonus=H(t,a,b,c)-beta(t)*(a+b+c)*h
    def slack(z):
        return bonus+sum((x[i]-x[i-1])*(y[i]+y[i-1]+2*z)*phi(t,r[i],r[i-1]) for i in range(3))
    return (min(slack(low),slack(hi)),bonus)
if __name__=='__main__':
 import random
 random.seed(413)
 for t in [.25,.2,.125,.06]:
    print("p",t)
    print("equal", [(r,phi(t,r,r),g(t,r,r,r,0)) for r in (t,.3,.4,.5,.5358) if r>=t])
    rdata=[]
    for _ in range(50000):
        r=[random.uniform(t,1) for i in range(3)]
        ang=random.uniform(0,2*pi)
        rdata.append((*g(t,*r,ang),*r,ang))
    print('negative',sum(val[0]<-1e-9 for val in rdata),'of',sum(val[0]<100 for val in rdata))
    print(min(rdata))

