from estimates import *
def counts(a,b,c,t):
  l=a+c;r=b+c;e=min(a,b)
  U=(sqrt(l*l+a*t)-l)/a
  V=(sqrt(r*r+b*t)-r)/b
  S=min(U+V,max(U,V))
  M=U+V-U*V
  return (1+U)*(1+V),1+U+V+2*U*V
def ranks(a,b,c,num=15):
  q0=a+b+2*c
  for k in range(2,num):
    l=0;r=50
    for _ in range(45):
       t=(l+r)*.5
       a2,b2=counts(a,b,c,t)
       if min(a2*10 if a2>=2 else a2,b2)>=k:r=t
       else:l=t
    yield r
def coarse(a,b,c):
  q0=a+b+2*c
  rs=list(ranks(a,b,c));tail=sum(h(q0+t) for t in rs)
  l=0;r=2
  for _ in range(40):
      t=(l+r)/2
      if h(q0+t)+tail<=h(q0):r=t
      else:l=t
  return r
def compare(a,b,c,delta):
  q0=a+b+2*c;h0=h(q0)
  data=[]
  for a,b in ((a,b),(b,a)):
    smax=(sqrt((b+c)**2+b*delta)-(b+c))/b
    for r in (.001,.25,.5,.75,1):
      s=1+r*smax
      e=max(0,2/s-1)
      Q=lambda u,v: a*u*u+2*c*u*v+b*v*v
      loss=h0-h(Q(1,s))
      leak=sum(h(Q(m+n*e,n))-h(Q(m+n,n)) for m in range(1,7) for n in range(1,7))
      data.append((leak/loss,a,b,c,s,e,delta))
  return max(data)
if __name__=='__main__':
 for x,y,r in ((1,1,1),(1,1.58,1),(1.35,1.35,1),(1.35,1.35,0),(1.25,1.3,.8),(1.25,1.3,.5),(1,1.15,1),(1,1.3,1),(.625,.625,0)):
    t=r*sqrt(max(0,x*y-1))
    d=x*y-t*t if x*y>=1 else 1
    a=x/d;b=y/d;c=-t/d
    q0=a+b+2*c
    cut=coarse(a,b,c)
    print(x,y,r,'q0',q0,'ranks',list(ranks(a,b,c,6)),'cut',cut,'leak',compare(a,b,c,cut))
