"""Review by fresh rational interpolation of the edge polynomials on every rectangle."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from collections import Counter
from pathlib import Path
import sys,signal,subprocess

def check(t):
    if not t:raise ArithmeticError("review failed")

@lru_cache(None)
def inverse(n):
    # Sample points i/(n+1) avoid the points at infinity after homogenization.
    B=[[Q(comb(n,j)*i**j*(n+1-i)**(n-j),(n+1)**n) for j in range(n+1)]
       +[Q(i==j) for j in range(n+1)] for i in range(n+1)]
    for i in range(n+1):
        p=B[i][i]
        B[i]=[x/p for x in B[i]]
        for j in range(n+1):
            if i!=j:
                t=B[j][i]
                B[j]=[a-t*b for a,b in zip(B[j],B[i])]
    check(all(B[i][j]==(i==j) for i in range(n+1) for j in range(n+1)))
    return [row[n+1:] for row in B]

def matrix(X,n):
    # Recover controls simultaneously along each column.
    return [[sum(v*b for v,b in zip(a,col)) for col in zip(*X)] for a in inverse(n)]

def positive(fn,n,m,dom=(Q(0),Q(1),Q(0),Q(1)),depth=0):
    a,b,c,d=dom
    X=[[fn(a+(b-a)*i/(n+1),c+(d-c)*j/(m+1)) for j in range(m+1)] for i in range(n+1)]
    C=matrix(list(zip(*matrix(X,n))),m)
    if min(map(min,C))>=0:return Counter({depth:1})
    check(depth<12)
    stats=Counter()
    for u in (a,(a+b)/2):
        for v in (c,(c+d)/2):
            stats.update(positive(fn,n,m,(u,u+(b-a)/2,v,v+(d-c)/2),depth+1))
    return stats

def flow(u,v):
    x=u/(1-u);y=v/(1-v)
    B=Q(161,1000);D=Q(46,100);eta=Q(803,1000)
    U=1+B*x;V=1+B*y
    bracket=(x*x+y*y)*(x*U+3*D)**2*U*V**3-eta*x*x*(4*U*V/3+D*x*V+D*y*U)**3
    return bracket*(1-u)**7*(1-v)**5

knots=[Q(j,20) for j in [0,*range(10,19),20]]
rates=[Q(j,10000) for j in [1082,1355,1310,1260,1240,1180,1080,910,580,0,0]]
def price(z):
    if z<=Q(1,2):return (1082+84*z+1353*z*z-858*z**3)/10000
    j=next(i for i,r in enumerate(knots) if r>=z)
    return rates[j-1]+(rates[j]-rates[j-1])*(z-knots[j-1])/(knots[j]-knots[j-1])

def h(z):return (324-573*z+301*z*z-547*z**3)/1000

def H(z):return h(z) if z<=Q(1,2) else 1037/(32000*z*z)-Q(341,1000)*z*z

def profile():
    stats=Counter()
    for a,b in zip(knots,knots[1:]):
        def xyz(z):return 1 if a==0 else z*z
        def L(z):return xyz(z)*(3*price(z)-H(z))
        for fn in [price,L]:
            positive(lambda z,w:fn(z),4,0,(a,b,Q(0),Q(1)))
        for c,d in zip(knots,knots[1:]):
            def F(z,w):
                return (z*z+w*w)*L(z)**2-36*z**4*xyz(z)**2*(price(z)+price(w))**3
            stats.update(positive(F,13 if a==0 else 11,9 if c==0 else 3,(a,b,c,d)))
    return stats

def calculus():
    x=Q(1,2)
    a=Q(1037,32000);q=Q(341,1000)
    check(h(x)==a/(x*x)-q*x*x)
    check(price(x)==rates[1])
    def slope(z):return (-573+602*z-1641*z*z)/1000
    def accel(z):return (602-3282*z)/1000
    for f in [lambda z:-slope(z),lambda z:2*h(z)-z*slope(z),lambda z:4*h(z)-z*slope(z)-z*z*accel(z)]:
       positive(lambda z,w:f(z),3,0,(Q(0),x,Q(0),Q(1)))
    check(slope(x)>=-2*a/x**3-2*q*x)
    b=Q(71,125);d=Q(98,125);C=Q(1,64)
    check((1-C)/(b*C)>Q(21,2)**2 and Q(21,2)*Q(31,100)**2>1)
    check(Q(21,2)*h(Q(31,100))>h(Q(0))/(1-d))
    # Antiderivative in the original integration variable u. Boundary u=2^(-2/d).
    def I(z):
        first=sum(Q(c,1000)*z*Q(1,2**j)/(1-d+d*j/2) for j,c in enumerate([324,-573,301,-547]))
        last=a*(1-4*z)/(1-2*d)-q*(1-z/4)
        return first+last
    # Rational enclosure of u0^(1-d)=2^(-27/49).
    low=Q(682537,10**6);high=Q(682538,10**6)
    check(low**49<Q(1,2**27)<high**49)
    m=min(I(low),I(high))
    check(m>Q(5359,10000) and m*b*Q(157,50)**2>3)
    print("integral endpoint bracket",low,high,"I >=",m,"constant product",m*b*Q(157,50)**2/3)

def main():
    signal.alarm(150)
    base=Path(__file__).resolve().parents[1]/'four'
    for name in ('flowdefect','profile_gap'):
        log=subprocess.run([sys.executable,'-B',base/(name+'.py')],check=True,capture_output=True,timeout=30)
        check(log.stdout==(base/(name+'.log')).read_bytes())
        print("source reproduction",name,"PASS",flush=True)
    for name,t,n in [('flow',positive(flow,7,5),1),('profile',profile(),100)]:
        check(sum(v*Q(1,4**i) for i,v in t.items())==n)
        print("independent interpolation",name,sorted(t.items()),"PASS",flush=True)
    calculus()
    print("PASS")

if __name__=='__main__':main()
