from math import sqrt
from itertools import permutations
def greedy(q):
 x,y,z=sorted(q,reverse=True)
 return max(1+x*x+y*y+z*z,1+x*x+x**4+y*y,1+x*x+x**4+x**6)
def score(t,u):
 v=(1-t*u)/(t+u)
 p,q,r=[(1-i)/(1+i) for i in (t,u,v)]
 l=1+p*q*r
 cor=[l/(1+i)**2 for i in (p,q,r)]
 G=greedy((t*t,u*u,v*v))
 H=1+t**4+u**4+v**4
 S=sum(x*x for x in cor)
 score=lambda x:S+x*x
 return (G,H,score(max(c*x*x for c,x in zip(cor,[t,u,v]))), score(l/(2+sum(sorted([p,q,r])[:2]))**2),S)
def pent(d,v,printing=False):
 c=(1-d*d)/(v*sqrt(1-d*d+v*v))
 p=c*v
 rs=[(1+d)**2,(1-d)**2,c*c]
 us=[2*c*(v+d),2*c*(v-d),2*c*(1-v)]
 A=sum(us)
 B=sum(u*(sum(rs)-r) for u,r in zip(us,rs))
 C=sum(u*(rs[(i+1)%3]*rs[(i+2)%3]) for i,u in enumerate(us))-us[0]*us[1]*us[2]
 R=(B+sqrt(max(0,B*B-4*A*C)))/(2*A)
 if R < max(rs):return None
 ts=[sqrt(1+((R-r)/u)**2)-(R-r)/u for u,r in zip(us,rs)]
 G=greedy([t*t for t in ts])
 H=1+sum(t**4 for t in ts)
 S=(sum(r*r for r in rs)+p**4)/(R*R)
 if printing:print(d,v,rs,us,R,ts,G,H,S)
 return G,H,S
if __name__=='__main__':
 for t,u in [(1,1),(1,.5),(.99,.7),(.98,.98),(.9,.4),(.65,.5),(.6,.6),(3**(-.5),3**(-.5))]:
  print(t,u,score(t,u))
 for d,v in [(0,.99),(0,.8),(0,.6),(0,.5),(0,.4),(0,.1),(0,1e-3),(.1,.2),(.2,.4),(.5,.7),(.8,.9),(.95,.975),(.999,.9991),(.999,.9999)]:
  pent(d,v,True)
def wedge(t):
 p=(1+t)/(1-t)
 s=sqrt((1+p*p)/2)
 z=p/(1+s)
 y=1/(z+(1-t*t)/t)**2
 x=z*z*y
 q=t*t
 h=q/(1+t)**2
 return x,y,(x*x+2*y*y)/q**2,1+max(q*q+q**4,q*q+h*h/q**2,2*h*h/q**2)
