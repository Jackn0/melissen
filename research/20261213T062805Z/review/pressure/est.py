from math import sqrt,pi,atan

def mass(a,b,c):
    u=sqrt(a*b+b*c+c*a)
    def F(x):return (x-atan(x))/(x*x) if x else 0.
    def G(x):return atan(x)/x if x else 1.
    A=sum(F(x/u) for x in [a,b,c])/(u*u)
    P=2*sum(G(x/u) for x in [a,b,c])/u
    return (27/80*P)**.6*A**.4/pi

def point(a,b,c):
    s=sqrt(a*b+b*c+c*a)
    d=a+b+c+2*s
    return a/d,b/d,c/d,s/d

def bound(a,b,c,s):
    D=1+c
    q=a+b
    mu=D*(1-c-s)/2
    u=s/q
    M=2*mu*mass(a,b,1)
    R=1+4*(1+u)/((1+u)**2-.25)
    M2=D/4*(R**.3*(mass(a,c,1)+mass(b,c,1))*10/7)
    f=0.
    for x in [a,b]:
        K1=x+D+2*(x+c+s)
        K2=x+4*D+4*(x+c+s)
        v1=D*(2*(x+c)+s)
        f+=2*mu*mass(x,1,K1)
        f+=2*max(0.,mu-v1)/(1+K1)*mass(1,K1,K2)
    L=2/(3*sqrt(D))
    return (min(M,M2)+f)/L, M/L,M2/L,f/L,L

if __name__=='__main__':
    from itertools import product
    for fixed in range(2):
       top=[]
       for i,j in product(range(101),repeat=2):
          i=max(.0001,i)*.01;j=max(.0001,j)*.01
          h=(1,i,j) if fixed==0 else (i,j,1)
          p=point(*h);v=bound(*p)
          top.append((v,*h))
       print(max(top))
    for h in [(1,0,1),(1,.1,.1),(1,.01,.01),(1,.00001,.00001),(.1,.1,1),(.01,.01,1),(.0001,.0001,1),(1,1,1),(1,1,0),(1,0.01,0)]:
       print(h,bound(*point(*h)))
