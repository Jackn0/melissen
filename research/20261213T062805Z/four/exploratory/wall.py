import math
from math import sqrt,pi,atan,atanh,asin,log1p
P=15/64
def G(a,b):
 return (a*a*atan(sqrt(b/a))+b*b*atan(sqrt(a/b)))/pi
phi0=(P*1.25*.5+1/32-G(1,.25))/.75
def W(s,z,A=1,t=.25):
 c=sqrt(1-s*s);a=A/max(1,z*z);b=a*z*z
 r=a*z
 d=max(a-2*s*r/c,b);D=d+2*s*r/c
 phi=max(.01,phi0-(min(a,b)-.25)/64)
 alpha=((1+s*s)/4-s*asin(s)/pi)/c
 H=P*r+c*(2*c*r+s*(a-b))*phi
 I=log1p(2*s*r/c/d)/(2*atanh(s)) if s else r/d
 return alpha*r*(D+d)-G(a,b)+t*t/2*(1-I)-H*(D+d-a-b)
if __name__=='__main__':
 for s in [0,.001,.01,.02,.04,.08,.1,.12,.2]:
    print(s,sqrt((1-s)/(1+s)),*[round(W(s,z),8) for z in [.5,.501,.6,.9,.96,.99,1,1.05,1.5,2]])
