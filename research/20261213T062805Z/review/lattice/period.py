"""Float experiments, not a certificate."""
from math import *
from itertools import product
def phi(z,s):
  if s==1:return (2*pi*z-1)*exp(-pi*z)
  return (exp(-pi*z/s)-s*exp(-pi*s*z))/(s-1)
def Psi(a,b,s):
  c=sqrt(a*b-1);ang=asin(1/sqrt(a*b));W=ang/(2*pi)
  for m in range(int(sqrt(21*s/a))+1):
    for n in range(1 if m==0 else 0,int(sqrt(21*s/b))+1):
      W-=phi(a*m*m+2*c*m*n+b*n*n,s)/(2 if m*n==0 else 1)
  return W
def FP(X,Y,s,N=1000):
  I=pi/2*copysign(1,X*Y)*exp(-pi*s*(X*X+Y*Y))
  if X*Y==0:return 0
  t=lambda u:X*Y/(X*X+u*u*Y*Y)*exp(-pi*s*Y*Y*(1-u*u))
  return sum(t((i+.5)/N) for i in range(N))/N-I
def period(a,t,s,N=4000):
  total=0.0
  for n in range(1,ceil(a*6)):
    sn,cs=sin(2*pi*n*t),cos(2*pi*n*t)
    if abs(sn)<1e-10:continue
    if s*n*n/a<17:
      for m in range(-int(n*t)-6,-int(n*t)+7):
        x=m+n*t
        total-=.5*copysign(1,x)*exp(-pi*s*(n*n/a+a*x*x))
    f=lambda u:exp(-pi*s*n*n/a*(1-u*u))*sn/(cosh(2*pi*n*u/a)-cs)
    total+=n/a*sum(f((i+.5)/N) for i in range(N))/N
  return total
def test():
  for a,b,s in [(2,2,2),(2,4,3),(1,2,3),(5,4,3),(1.2,10,2),(3,3,1.5)]:
    c=sqrt(a*b-1)
    va=period(a,c/a,s);vb=period(b,c/b,s)
    x=Psi(a,b,s)
    print(a,b,s,va,vb,(va+vb)*s/(s-1),x)
if __name__=='__main__':
 import signal
 signal.alarm(50)
 test()
def Dawson(t):
    s=term=t
    for j in range(1,300):
      term*=t*t*(2*j-1)/(j*(2*j+1));s+=term
      if abs(term)<1e-14*abs(s):break
    if abs(t)>7:
      s=term=.5/t
      for j in range(1,20):
        term*=(2*j-1)/(2*t*t);s+=term
      return s
    return exp(-t*t)*s
def Fourier(a,t,s):
    tot=0
    for n in range(1,ceil(7*a)):
      for d in range(1,ceil(7*a/n)):
        x=sqrt(pi/a)*(n*sqrt(s)-d/sqrt(s))
        tot+=exp(-2*pi*n*d/a)*sin(2*pi*n*d*t)*Dawson(x)
    return 2*tot/sqrt(pi*s*a)
def stretched(a,t,rho,N=1000):
    # signed Hilbert derivative
    W=sqrt(rho)-1/sqrt(rho)
    total=0
    for i in range(N):
      u=(i+.5)*sqrt(20*a)/N
      w=sqrt(W*W+u*u)
      z=((w+sqrt(w*w+4))/2)**2
      dz=2*z/sqrt(w*w+4)
      g=0
      for n in range(1,ceil(sqrt(15*a/z))):
         for j in range(1,ceil(sqrt(15*a*z))):
            g+=sin(2*pi*n*j*t)*exp(-pi*(n*n*z+j*j/z)/a)*(n*n-j*j/(z*z))
      total+=g*dz/w
    return -2/(a*sqrt(a))*total*sqrt(20*a)/N
