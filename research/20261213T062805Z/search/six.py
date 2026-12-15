from localcost import *
def six(q,p):
    a,b,c=q*p,q*(1-p),1.
    s=sqrt(a*b+q);d=1+q+2*s;f=1+4*q+4*s
    x,y,z=[2*(q+c)+2*sqrt(2)*s-r for r in (a,b,c)]
    v=s/q+1 if q else 1e10
    l=sqrt(2)-1;w=(1-(v/(v+l))**4)/(1-(v/(v+1))**4) if q else l
    if q:
        def rest(x,n):
            if n==0:return (1-(x/(x+l))**4)/(1-(x/(x+1))**4)
            return 1-(x/(x+l))**4+(x/(x+1))**4*rest(x+1,n-1)
        w=rest(v,4)
    A=[(a,c,y),(b,c,x),(a,y,z),(b,x,z),(c,x,y),(x,y,z)]
    G=[(a,c,d),(b,c,d),(a,d,f),(b,d,f)]
    return [[tuple(i/d for i in t) for t in L] for L in (G,A)]+[w]
def ratio(q,p,t):
    G,A,w=six(q,p)
    cost=lambda v:h(*sorted(v),t)
    r=sum(map(cost,A))
    g1=sum(map(cost,G[:2]));g2=sum(map(cost,G[2:]))
    return r/(g1+w*g2)
if __name__=='__main__':
    for p in [0,.25,.5]:
      for q in [0,.001,.003,.01,.03,.1,.2,.4,.8,1/(1-p)]:
        r=[(ratio(q,p,i/400),i/400) for i in range(1,401)]
        print(p,q,min(r),min(r[:40]))
