from math import *
from heapq import heappush,heappop
def area(a,b,c):
  if not c:
    A=(a+b)*sqrt(a*b)
    B=a*a*atan(sqrt(b/a))+b*b*atan(sqrt(a/b))
  else:
    A=sqrt(a*b*c*(a+b+c));h=A/(a+b+c)
    B=sum(r*r*atan(h/r) for r in [a,b,c])
  return A,(A-B)/pi
def status(a,b,c,end=2500):
  A,H=area(a,b,c);Q=[]
  def add(i,j,k):heappush(Q,(i+j+k+2*sqrt(i*j+i*k+j*k),i,j,k))
  add(1/a,1/b,1/c if c else 0)
  n=0;z=0
  for K in [4,9,20,50,100,250,500,1000,2500,5000,10000]:
    if K>end:break
    while Q[0][0]<=K:
      r,i,j,k=heappop(Q);n+=1;z+=1/(r*r)
      add(i,j,r);add(i,k,r);add(j,k,r)
    yield (H-z+(n+.5)/(K*K))/A
if __name__=='__main__':
  V=list(status(1,1,0))
  print('unit',V)
  for a,b in [(1,.9),(1,.75),(1,.5),(1,.25),(1,.1),(1,.01),(.5,.5)]:
    print(a,b,0,*[round(z/u,3) for z,u in zip(status(a,b,0),V)])
  for a,b,c in [(1,1,.25),(1,1,.1),(1,1,.05),(1,1,.01),(1,.75,.333),(1,.75,.05),(1,.25,.25),(.5,.5,.5),(.5,.5,.05),(.4,.4,.4),(.1,.1,.1)]:
    print(a,b,c,*[round(z/u,3) for z,u in zip(status(a,b,c),V)])
