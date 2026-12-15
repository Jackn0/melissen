import math
from explore import *
def G5(t,u,w):
 return 1+sum(sorted([q**(4*k) for q in [t,u,w] for k in range(1,5)]+[(t/(1+t))**4]*2,reverse=True)[:4])
def M5(t,u):
 w=(1-t*u)/(t+u)
 a=(1+t)/(1+u)/(1+w)
 b=(1+u)/(1+t)/(1+w)
 c=(1+w)/(1+u)/(1+t)
 return G5(t,u,w)-a*a*(1+t**4)-b*b-c*c-max((a/4)**2,(b*u*u)**2,(a*t**4)**2)
def P5(d,v):
 if d+v>=1 or v<=d:return None
 M=1-d*d
 K=M+v*v
 r=[v/(2-v)*(1+d)/(1-d),v/(2-v)*(1-d)/(1+d),M/v/(2-v)/K,M*v/(2-v)/K]
 if max(r)>=1:return None
 l=[2*e/(2-v)/sqrt(K) for e in [v+d,v-d,1-v]]
 t,u,w=sorted((e/(1-i+sqrt((1-i)**2+e*e)) for e,i in zip(l,r)),reverse=True)
 return G5(t,u,w)-sum(y*y for y in r)-max((1/4)**2,(t*t*max(r))**2)
def W5(t):
 x,y,a,g=wedge(t)
 q=t*t
 h=1/(1+t)**2
 j=1/(1+2*t)**2
 base=1+sum(sorted([z*z for z in [q,q*q,q**3,h,h,j,j]],reverse=True)[:3])
 return base-a-max(x*x, (y/q/(1+sqrt(y))**2)**2)
if __name__=='__main__':
 m=(10,)
 p=(10,)
 w=(10,)
 n=150
 for i in range(n):
  t=1/sqrt(3)+(1-1/sqrt(3))*(i+.01)/n
  for j in range(n+1):
   u=sqrt(1+t*t)-t+(2*t-sqrt(1+t*t))*j/n
   m=min(m,(M5(t,u),t,u))
   v=.5+.5*(i+.01)/n
   d=(1-v)*j/n
   z=P5(d,v)
   if z is not None:p=min(p,(z,d,v))
 for i in range(2000):
  t=(i+.5)/2000
  w=min(w,(W5(t),t))
 print(m,p,w)
