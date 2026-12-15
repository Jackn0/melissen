from math import sqrt

def scores(a,b,c):
 S=a+b+c
 s=sqrt(a*b+b*c+c*a)
 K=S+2*s
 L=[2*S-i+2*sqrt(2)*s for i in (a,b,c)]
 G=[2*S+2*K-3*i for i in (a,b,c)]
 U=2*(G[0]+b+c)-K
 return sum(1/i**2 for i in L),1/K**2+1/G[0]**2+max(1/U**2,1/G[1]**2),U,K,G,L
if __name__=='__main__':
 best=(99,)
 for i in range(120):
  b=i/119
  for j in range(i+1):
   c=j/119
   l,g,u,k,G,L=scores(1,b,c)
   best=min(best,((g-l)*k*k,b,c))
 print(best)
 for b in [0,.00001,.01,.1,.2,.3,.4,.5,.6,.7,.8,.9,1]:
  for c in [0,b]:
   l,g,u,k,G,L=scores(1,b,c)
   print(b,c,(g-l)*k*k)
