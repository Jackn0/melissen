"""Independent certificates for triangular octahedra: no imports of solver code."""
from fractions import Fraction as F
from math import comb,isqrt
from pathlib import Path
from collections import Counter
import signal
ROOT=Path(__file__).resolve().parents[1]/"search"
def require(x):
    if not x:raise ArithmeticError('failed check')


class P:
    def __init__(self,p):
        self.m={k:v for k,v in p.items() if v} if type(p)==dict else {(0,0):p} if p else {}
    def __neg__(self):return P({k:-v for k,v in self.m.items()})
    def __add__(self,q):
        m=self.m.copy()
        for k,v in poly(q).m.items():m[k]=m.get(k,0)+v
        return P(m)
    __radd__=__add__
    def __sub__(self,q):return self+(-q)
    def __rsub__(self,q):return (-self)+q
    def __mul__(self,q):
        m={}
        for (i,j),x in self.m.items():
            for (r,s),y in poly(q).m.items():
                k=i+r,j+s
                m[k]=m.get(k,0)+x*y
        return P(m)
    __rmul__=__mul__
    def __pow__(self,n):
        require(isinstance(n,int) and n>=0)
        if n==0:return P(1)
        q=self**(n//2)
        return q*q*self if n%2 else q*q
    def coef(self,a,b,d):
        # Rectangle [a,a+1]/d x [b,b+1]/d. No de Casteljau splitting.
        n=max(i for i,j in self.m)
        m=max(j for i,j in self.m)
        def vector(x,k,r):
            return [sum(comb(r,h)*comb(k-r,i-h)*x**(r-h)*(x+1)**h
                        for h in range(max(0,r+i-k),min(i,r)+1)) for i in range(k+1)]
        X=[vector(a,n,i) for i in range(n+1)]
        Y=[vector(b,m,j) for j in range(m+1)]
        # All coefficients have a positive rescaling by binomial terms.
        c=[[0]*(m+1) for _ in range(n+1)]
        for (i,j),v in self.m.items():
            for k,xx in enumerate(X[i]):
                for l,yy in enumerate(Y[j]):c[k][l]+=v*d**(n+m-i-j)*xx*yy
        return sum(c,[])


def poly(x):return x if type(x)==P else P(x)


class R:
    def __init__(self,p,q=1):self.p=poly(p);self.q=poly(q)
    def __neg__(self):return R(-self.p,self.q)
    def __add__(self,q):
        b=rat(q);return R(self.p*b.q+self.q*b.p,self.q*b.q)
    __radd__=__add__
    def __sub__(self,q):return self+(-q)
    def __rsub__(self,q):return -self+q
    def __mul__(self,q):
        b=rat(q);return R(self.p*b.p,self.q*b.q)
    __rmul__=__mul__
    def __truediv__(self,q):
        b=rat(q);return R(self.p*b.q,self.q*b.p)
    def __rtruediv__(self,q):return rat(q)/self
    def __pow__(self,n):return R(self.p**n,self.q**n)
    def same(self,q):require(not (self-q).p.m)


def rat(x):return x if type(x)==R else R(x)


def polynomial_checks():
    x,y=R(P({(1,0):1})),R(P({(0,1):1}))
    u=1-x*y;d=1+x+y-x*y
    h=(x+y)/u
    z=(1-h)/(1+h)
    a=(1+y)*u/((1+x)*d);b=(1+x)*u/((1+y)*d);c=(1+x)*(1+y)*d/(4*u)
    for i,j,k,r in ((x,y,z,a),(y,z,x,b),(z,x,y,c)):
        r.same((1+j)*(1+k)/(2*(1+i)))
    for i,j,r,s in ((x,y,a,b),(x,z,a,c),(y,z,b,c)):
        L=(1-i*i)*(1-r)/(2*i)+(1-j*j)*(1-s)/(2*j)
        (L*L).same(4*r*s)
    (1/a).same((1+h)*(1+x)/(1+y));(1/b).same((1+h)*(1+y)/(1+x))
    (1/c).same(4/((1+h)*(1+x)*(1+y)))
    p=(1-x)**2/(1+x)**2;q=(1-y)**2/(1+y)**2
    ((1-z)**2/(1+z)**2).same(h**2)
    X=(1+x)**2*(2+x+y+y*y-x*y)*((1+x)*d+(1+y)*u)/(8*(1+x*x)*d*d)
    Y=(1+y)**2*(2+x+y+x*x-x*y)*((1+y)*d+(1+x)*u)/(8*(1+y*y)*d*d)
    X.same((1-a*a)/(1-p*p));Y.same((1-b*b)/(1-q*q))
    Z=(1-c*c)/(1-h**4)
    # Use Z only for ordered angles. Then h^2=q_z<1.
    count=Counter()
    for i in range(4):
        for j in range(4):
            if max((y-x).p.coef(i,j,8))<0 or max((z-y).p.coef(i,j,8))<0:count['excluded']+=1
            elif min((X+Y+Z-2).p.coef(i,j,8))>=0:count['direct']+=1
            elif min((15*(X+Y-2)+16*(1-c*c)).p.coef(i,j,8))>=0:count['max']+=1
            else:raise ArithmeticError((i,j))
    print('compact t>=1/4 independent Bernstein grid',count,flush=True)
    bound=2+11*h/10
    for f in [2*(X+Y),2*(X*p*p+Y)/(a*a),2*(X+Y*q*q)/(b*b),2*(X*p+Y*q)/(a*b)]:
        diff=bound-f
        require(min(diff.p.coef(0,0,80))>=0 and min(diff.q.coef(0,0,80))>0)
    print('thin h<=1/80 all four Bernstein bounds',flush=True)
    # Rational comparisons in the two asymptotic remainders.
    h=F(1,80)
    require(F(13,5)**13*h**7<F(27,100)**13*(1-3*h/2)**20)
    require(F(16,9)*h*h*100<F(3,100)*(1-3*h/2)**3)
    require(2+(1-h*h/4)>F(2999,1000))
    require(F(2999,1000)/(1+h)**2/(1+h/2)**2>F(285,100))
    require((1+F(948,1000))*F(81,100)/F(19,10)>F(83,100) and F(948,1000)**2<F(9,10))
    require(F(285,100)*10*F(83,100)*F(65,1000)/(1+h)**6>F(137,100))
    require(F(285,100)*10*F(83,100)*F(55,1000)/(1+h)**6>F(113,100))
    B=F(96,2048)
    require((1+B/4)/4<F(504,1000)**2)
    require(F(2,5)**2/(1-B)**5<F(452,1000)**2)
    require(F(2,5)**2*(1+B/4)<F(403,1000)**2)
    print('rational endpoints PASS',flush=True)


def finite_integral():
    def atan_bounds(d):
        z=F(1,d)
        v=sum((-1)**k*z**(2*k+1)/(2*k+1) for k in range(17))
        return v-z**35/35,v
    a,b=atan_bounds(2);c,d=atan_bounds(3)
    total_lo=1/(b+d);total_hi=1/(a+c)
    klist=Counter({1:1})
    roots=[(0,1,1,1)]
    while roots:
        a,b,c,s=roots.pop();require(s*s==a*b+b*c+c*a)
        k=a+b+c+2*s
        if k>192:continue
        klist[k]+=2
        for i,j in [(a,b),(a,c),(b,c)]:roots.append((i,j,k,s+i+j))
    # m(s)=4/3*s^(1/2)-1. Upper-bound the fourth root of s^2 by its
    # tangent at a positive abscissa, then E and the upper bound are affine in y^2.
    def rootup(v):
        d=1<<47
        return F(1+isqrt(v.numerator*d*d//v.denominator),d)
    def check(lo,hi):
        u=(lo+hi)/2
        m=rootup(u)
        for z in (lo,hi):
            E=n+z*z*(total_lo-Q)
            I=S*m*(3+z*z/(u*u))/3-n+z*z*(total_hi-Q)/3
            if 20*I>=13*E:
                require(hi-lo>F(1,10**6))
                return check(lo,u)+check(u,hi)
        return 1
    n=leaves=0;S=Q=F()
    breaks=sorted(klist)
    if breaks[-1]!=192:breaks.append(192)
    for i,j in zip(breaks,breaks[1:]):
        n+=klist[i]
        S+=klist[i]*rootup(F(1,i))
        Q+=F(klist[i],i*i)
        leaves+=check(F(i),F(j))
    print('strip integral bends',sum(klist.values()),'affine upper leaves',leaves,flush=True)


def shape_log(narrow):
    U=1<<30
    rows=(ROOT/('tc_narrow.log' if narrow else 'tc_broad.log')).read_text().splitlines()
    first,last,k=(6,42,512) if narrow else (21,149,256)
    aggregate=Counter()
    covered=Counter()
    for line in rows[:-1]:
        w=line.split()
        j,level,h,H,v,V=map(int,w[1:7])
        require(first<=j<last and max(U//80,j*U//k)<=h<H<=(j+1)*U//k and 0<=v<V<=U//2)
        if w[0]=='skip':
            require(h*v*(U*U*U+H*H*v)>(U-v)*H*U**3 or (U-V)*h*U*(U+h)>(U-h)*(U**3+h*h*V))
            aggregate['skip']+=1
        else:
            require(w[0]=='pass' and int(w[7])<U//100+1 and int(w[8])>=0)
            require(int(w[9])*(5 if narrow else 4)<=192*U and float(w[10])>0)
            aggregate['pass']+=1
            for t,x in zip(['boxes','sweeps','atoms'],w[-3:]):aggregate[t]+=int(x)
        covered[j,h,H,v,V]+=1
    for j in range(first,last):
        a=max(U//80,j*U//k);b=(j+1)*U//k
        rect=[(h,H,v,V) for (i,h,H,v,V),m in covered.items() if i==j for _ in range(m)]
        require(sum((H-h)*(V-v) for h,H,v,V in rect)==(b-a)*U//2)
        for i,(h,H,v,V) in enumerate(rect):
            for g,G,s,S in rect[:i]:require(g>=H or h>=G or v>=S or s>=V)
    print('narrow' if narrow else 'broad',aggregate,flush=True)


if __name__=='__main__':
    signal.alarm(90)
    polynomial_checks()
    finite_integral()
    shape_log(True);shape_log(False)
    print('PASS',flush=True)
