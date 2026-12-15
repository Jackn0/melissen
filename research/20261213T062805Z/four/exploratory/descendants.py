from math import sqrt
import heapq
import itertools

def descendants(boundaries,n):
 q=[]
 def push(a,b,c):
  k=a+b+c+2*sqrt(a*b+b*c+a*c)
  heapq.heappush(q,(k,a,b,c))
 for f in boundaries:push(*f)
 for i in range(n):
  k,a,b,c=heapq.heappop(q)
  yield k
  push(k,b,c);push(a,k,c);push(a,b,k)

def octa(a,b,c):
 z=[a,b,c]
 s=sqrt(a*b+b*c+a*c)
 m=2*(a+b+c)+2*sqrt(2)*s
 new=[m-i for i in z]
 faces=[[z[i] if l[i] else new[i] for i in range(3)] for l in itertools.product([0,1],repeat=3) if not all(l)]
 return new,faces

def compare(a,b,c,n):
 L,faces=octa(a,b,c)
 diff=0
 ratio=0
 mini=(10,)
 for j,(u,v) in enumerate(zip(descendants([(a,b,c)],n+3),itertools.chain(sorted(L),descendants(faces,n)))):
  if j==0:base=u
  diff+=(base/u)**2-(base/v)**2
  loss=diff*(u/base)**2/(j+1)
  mini=min(mini,(loss,j))
  if j+1 in (3,4,5,6,7,12,23,100,1000,10000,100000,1000000):
   print(j+1,'ratio %.6g delta %.8g min %.8g @%d'%(u/v,diff,*mini))
 return mini
if __name__=='__main__':
 for z in [(1,1,1),(1,1,0),(1,.25,.25),(1,.01,0)]:
  print(z)
  print(compare(*z,10000))
