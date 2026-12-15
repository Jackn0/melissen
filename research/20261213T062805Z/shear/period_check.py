"""Numerical cross-check of exact identities only, not part of the proof."""
import numpy as np
from scipy.special import dawsn, ive
from scipy.integrate import quad
from math import sqrt,pi,atan2
def verify(a,c,s):
 b=(1+c*c)/a
 m,n=np.mgrid[:112,:112]
 q=a*m*m+2*c*m*n+b*n*n
 weight=(1.-.5*(m==0))*(1.-.5*(n==0))
 weight[0,0]=0
 f=(np.exp(-pi*q/s)-s*np.exp(-pi*q*s))/(s-1)
 z=(s+1/s)*.5
 w=(s-1/s)*.5
 g=np.exp(-pi*q/s)*((2*pi*z*q-1)*ive(0,w*pi*q)-2*pi*q*w*ive(1,w*pi*q))
 A=atan2(1,c)/(2*pi)
 target=A-(weight*f).sum(),A-(weight*g).sum()
 n,d=np.mgrid[1:65,1:65]
 def edge(a):
  sn=np.sin(2*pi*n*d*c/a)
  val=-2*sqrt(s)/(sqrt(pi*a)*(s-1))*(np.exp(-2*pi*n*d/a)*sn*dawsn(sqrt(pi/a)*(n*sqrt(s)-d/sqrt(s)))).sum()
  def derivative(v):
   u=sqrt(v*v+(sqrt(s)-1/sqrt(s))**2)
   z=((u+sqrt(u*u+4))/2)**2
   c1=n*n*z
   c2=d*d/z
   return (sn*(c1-c2)*np.exp(-pi*(c1+c2)/a)).sum()*(-2*pi/a/sqrt(u*u+4)/u)
  val2=quad(derivative,0,25,epsabs=3e-14,epsrel=3e-14)[0]*2/pi/sqrt(a)
  return np.array((val,val2))
 err=np.abs(edge(a)+edge(b)-target)
 print(a,c,s, 'abs errors',*err)
 assert max(err)<1e-11
for a,c in [(1.,1.),(.27,.37),(.83,-.91),(4.3,-1.3),(10.,.3),(2.3,2.7)]:
 for s in [1.01,2.,8.5]:
  verify(a,c,s)
