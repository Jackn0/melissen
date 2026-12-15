"""An exact planar cubic-cost certificate for b=71/125.
No numeric libraries are used.
"""
from fractions import Fraction as F
from collections import Counter
from math import comb,factorial,lcm
from flowdefect import prove

class Poly(dict):
    def __add__(a,b):
        c=Counter(a)
        c.update(Poly.make(b))
        return Poly({ij:v for ij,v in c.items() if v})
    __radd__=__add__
    def __mul__(a,b):
        c=Counter()
        for (i,j),x in a.items():
            for (k,l),y in Poly.make(b).items():c[i+k,j+l]+=x*y
        return Poly({ij:v for ij,v in c.items() if v})
    __rmul__=__mul__
    def __sub__(a,b):return a+(-1)*b
    def __rsub__(a,b):return b+(-1)*a
    def __pow__(a,n):
        z=Poly.make(1)
        for _ in range(n):z=z*a
        return z
    @staticmethod
    def make(c):return c if isinstance(c,Poly) else Poly({(0,0):F(c)})

def verify(poly):
    n=max(i for i,j in poly);m=max(j for i,j in poly)
    d=lcm(*(v.denominator for v in poly.values()))
    factors=[(factorial(n)//comb(n,i))*(factorial(m)//comb(m,j)) for i in range(n+1) for j in range(m+1)]
    grid=[[sum(int(poly.get((k,l),0)*d)*factors[k*(m+1)+l]*comb(i,k)*comb(j,l)
               for k in range(i+1) for l in range(j+1))
           for j in range(m+1)] for i in range(n+1)]
    leaves=prove(grid)
    assert sum(count*4**(16-k) for k,count in leaves.items())==4**16
    return leaves

H0=[F(n,1000) for n in (324,-573,301,-547)]
U0=[F(n,10000) for n in (1082,84,1353,-858)]
knots=list(range(10,19))+[20]
rates=[F(n,10000) for n in (1355,1310,1260,1240,1180,1080,910,580,0,0)]
a1,a2=F(1037,32000),F(-341,1000)
def ev(c,x):
    y=0
    for v in reversed(c):y=x*y+v
    return y
def pieces(arg):
    x=arg*F(1,2)
    yield x,ev(U0,x),ev(H0,x),Poly.make(1)
    for i,(a,b) in enumerate(zip(knots,knots[1:])):
        x=(a+arg*(b-a))*F(1,20)
        U=rates[i]+(rates[i+1]-rates[i])*arg
        yield x,U,a1+a2*x**4,x**2

def certificate():
    assert ev(U0,F(1,2))==rates[0]
    assert ev(H0,F(1,2))==4*a1+a2/4
    counts=Counter();boxes=0
    for x,u,H,D in pieces(Poly({(1,0):F(1)})):
        L=3*u*D-H
        verify(L)
        if u:verify(u)
        for y,v,_,_ in pieces(Poly({(0,1):F(1)})):
            R=(x*x+y*y)*L**2-36*x**4*D**2*(u+v)**3
            counts.update(verify(R))
            boxes+=1
    print('profile edge boxes',boxes,'leaves',sum(counts.values()),'depths',sorted(counts.items()))

def calculus():
    # H decreases. 4H-xH'-x^2H'' >=0, 2H-xH' >=0.
    x=Poly({(1,0):F(1,2)})
    for c in [[-j*H0[j] for j in range(1,4)],
              [(4-j*j)*H0[j] for j in range(4)],
              [(2-j)*H0[j] for j in range(4)]]:
        verify(ev(c,x))
    h=F(1,2)
    assert ev([j*H0[j] for j in range(1,4)],h)>=-2*a1/h**3+2*a2*h
    print('verified required derivative signs and slope at 1/2')
    b=F(71,125);d=(1+b)/2;v=2/d-2
    C=F(1,64)
    assert (1-C)/(b*C)>=F(21,2)**2
    assert F(21,2)*F(31,100)**2>=1
    assert F(21,2)*ev(H0,F(31,100))>=H0[0]/(1-d)
    # Convex-position integration by exact rational bounds for 2^(-v).
    def val(k):
        return (sum(c*k*h**i/(v+i) for i,c in enumerate(H0))+
                a1*(1-k/h**2)/(v-2)+a2*(1-k*h**2)/(v+2))*2/d
    a=F(0);z=F(1)
    for _ in range(50):
        r=(a+z)/2
        if r**v.denominator<=F(1,2)**v.numerator:a=r
        else:z=r
    lower=min(val(a),val(z))
    # pi > 3.14 by alternating arctangent terms at 1/2 and 1/3.
    P=4*sum((-1)**k * F(1,j**(2*k+1)*(2*k+1)) for j in (2,3) for k in range(8))
    assert P>F(314,100)
    assert lower>F(5359,10000)
    assert F(5359,10000)*b*F(314,100)**2/3>1
    print('tail b',b,'C',C,'d',d,'v',v)
    print('integral lower',lower,'>5359/10000')
    print('threshold product lower',F(5359,10000)*b*F(314,100)**2/3)
if __name__=='__main__':
    certificate();calculus();print('PASS')
