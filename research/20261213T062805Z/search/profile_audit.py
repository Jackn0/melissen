"""Separate exact audit of the shape spline and initial comparison.
Global monomials, centered Taylor enclosures, direct moments for scaled intervals.
"""
from pathlib import Path
from fractions import Fraction as Q
from functools import lru_cache
from math import comb
PATH=Path(__file__).resolve().parents[1]/"profile"/"fit_542_32_20.dat"
h,d,p=[[Q(int(s),10**9) for s in row.split()] for row in PATH.read_text().splitlines()]
n=32
assert len(h)==len(d)==len(p)==n+1
def prod(f,g):
    a=[0]*(len(f)+len(g)-1)
    for i,x in enumerate(f):
        for j,y in enumerate(g):
            a[i+j]+=x*y
    return a
def linear(*parts):
    return [sum(a*f[i] for a,f in parts if i<len(f)) for i in range(max(len(f) for a,f in parts))]
def at(f,x):return sum(y*x**j for j,y in enumerate(f))
def D(f):return [j*y for j,y in enumerate(f)]
def derivative(f):return D(f)[1:]
def nonneg(f,l,r,depth=0):
    m=(l+r)/2
    a=[sum(y*comb(j,i)*m**(j-i) for j,y in enumerate(f) if j>=i) for i in range(len(f))]
    if a[0]>=sum(abs(y)*((r-l)/2)**i for i,y in enumerate(a) if i>0):return 1
    if a[0]<0 or depth>=16:raise ValueError((f,l,r))
    return nonneg(f,l,m,depth+1)+nonneg(f,m,r,depth+1)
def atan_inv(n,upper):
    return sum(Q((-1)**j,n**(2*j+1)*(2*j+1)) for j in range(18+upper))
pilo=16*atan_inv(5,False)-4*atan_inv(239,True)
assert pilo>Q(314159,100000)
polys=[]
cases=0
for i in range(n):
    x,y=Q(i,n),Q(i+1,n)
    # Build Hermite forms in global z, using value and derivative basis functions.
    X=[-i,n];Y=[1+i,-n]
    H=linear((h[i],prod(prod(Y,Y),[1-2*i,2*n])),
             (h[i+1],prod(prod(X,X),[3+2*i,-2*n])),
             (d[i],prod(X,prod(Y,Y))),(-d[i+1],prod(Y,prod(X,X))))
    assert at(H,x)==h[i] and at(H,y)==h[i+1]
    assert at(derivative(H),x)==n*d[i] and at(derivative(H),y)==n*d[i+1]
    P=linear((p[i],Y),(p[i+1],X))
    A=linear((1,H),(6,[0]+P))
    for f in [P,linear((1,P),(-1,D(P))),linear((-1,derivative(H)),),
              linear((2,H),(-1,D(H))),linear((4,H),(-1,D(D(H)))),
              linear((9*pilo**2,prod(P,P)),(-1,prod(A,prod(A,A))))]:
        cases+=nonneg(f,x,y)
    polys.append(H)
def H(z):
    return at(polys[min(int(z*n),n-1)],z)
beta=Q(271,500);delta=(1+beta)/2;v=2/delta-2;C=Q(2,25)
@lru_cache(None)
def power(z):
    if not z:return Q(0),Q(0)
    if z==1:return Q(1),Q(1)
    # x^v, grid 10^-25.
    scale=10**25
    a,b=0,scale
    u=z.numerator**v.numerator*scale**v.denominator
    w=z.denominator**v.numerator
    while b>a+1:
        j=(a+b)//2
        if j**v.denominator*w<=u:a=j
        else:b=j
    return Q(a,scale),Q(b,scale)
def integral(q):
    # 2/delta int_0^1 z^(v-1) H(q z) dz
    if not q:
        val=H(0)/(1-delta)
        return val,val
    lo=hi=Q(0)
    for i,f in enumerate(polys):
        if Q(i,n)>=q:break
        for sign,z in [(1,min(Q(i+1,n),q)),(-1,Q(i,n))]:
            val=sign*sum(a*z**j/(v+j) for j,a in enumerate(f))
            u=[val*x for x in power(z)]
            lo+=min(u);hi+=max(u)
    s=[2*t/(delta*x) for t in (lo,hi) for x in power(q)]
    return min(s),max(s)
lo,hi=integral(Q(1))
assert lo*beta>1
assert Q(3,5)**delta.denominator>=Q(1,2)**delta.numerator
assert Q(46,10)**2<(1-C)/(C*beta)
assert Q(467,1000)**2*Q(46,10)>1
assert H(Q(3,5))>0
diff=min(Q(46,10)*H(Q(467,1000)*Q(j+1,100))-integral(Q(j,100))[1] for j in range(60))
assert diff>0
print("PASS centered Taylor subintervals",cases)
print("integral, floor 10^14",int(10**14*lo),int(10**14*hi))
print("beta times integral, floor 10^14",int(10**14*beta*lo),int(10**14*beta*hi))
print("initial-term direct moments margin, floor 10^14",int(10**14*diff))
# n<=3. First two corner items no larger than q=(sqrt(1+h^2)-h)^2.
# area/R² >= a+2/sqrt(q) by convexity of cot, a=2 sqrt(q)/(1-q).
for j in range(100):
    a=Q(2*j,100)/(1-Q(j,100)**2)
    assert (a+Q(200,j+1))*(1-C)>Q(22,7)*(1+2*Q(j+1,100)**4)
print("initial n<=3 by 100 intervals in sqrt(q)")
