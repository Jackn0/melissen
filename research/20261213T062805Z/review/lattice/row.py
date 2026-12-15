from estimates import *
def bound(d):
    return (1+d/1.04)*exp(-pi*d)
def weak_rank(a,k):
    lo=.5625/a-max(.08 if a<.2 else 0,a/9)
    if k==1:return lo
    l=lo;r=100/a
    for _ in range(40):
        T=(l+r)/2
        V=1.25+(T-lo)/(2.5/a-.4*a)
        U=V+sqrt(max(0,(T-.5625/a)/a))
        if a<.2:U=(1+sqrt(.08/a))*V+sqrt(max(0,(T-.5625/a+.08)/a))
        if 1+1.25*(U-1)+V-1.25+(1 if k==2 else 2)*(U-1)*(V-1.25)<k:l=T
        else:r=T
    return l
def left(a,beta,N=10):
    return sum(bound((m+beta*n)**2/a-1/a-a*(m+beta*n-n)**2/((m+beta*n)**2-1))
               for m in range(1,N) for n in range(1,N))
def Ld(a,p,beta,N=10):
    h0=h(1/a+a*(1-p)**2);acc=0
    for m in range(1,N):
      for n in range(1,N):
        def term(u):return h(a*(n-p*u)**2+u*u/a)
        acc+=term(m+beta*n)-term(m+n)
    return acc/h0/(1-beta)/a
if __name__=='__main__':
 for a in [.1,.15,.2,.25,.3,.4,.5,.6,.7,.8,5/6]:
    print(a,'weak total',sum(bound(weak_rank(a,k)) for k in range(1,25)),1-bound(.5*a),
          'left cost',max((Ld(a,p,1/3),p) for p in [j/100 for j in range(-20,76)]))
