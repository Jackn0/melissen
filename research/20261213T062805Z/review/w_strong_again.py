"""Independent W algebra, Bernstein signs, coverage, and L chain formulas."""
from pathlib import Path
from fractions import Fraction as Q
import sympy as s
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
p=Path(__file__).resolve().parents[1]/'search'
def check(expr):assert not s.cancel(expr)
def signs(expr,x,l,r):
    z=s.symbols('z')
    num,den=s.cancel(expr).as_numer_denom()
    for q in num,den:
        f=s.Poly(q,x)
        coeff=s.Poly(sum(c*(l+r*z)**i*(1+z)**(f.degree()-i) for (i,),c in f.terms()),z).all_coeffs()
        if q==num:orientation=1 if sum(coeff)>0 else -1
        assert min(orientation*k for k in coeff)>=0
        if q==den:assert min(orientation*coeff[0],orientation*coeff[-1])>0
    return s.degree(num,x)
def algebra():
    u,h,j,v=s.symbols('u h j v')
    t=2*u/(1-u*u); c=2*t/(1+t*t); sn=(1-t*t)/(1+t*t)
    X=t*(1+u)**2/2
    a=c*X/(1+c)
    K=t**2/X**2
    Y=t**2/a
    L=(1+u*u)/(2*(1+u))
    W=(1-u*u)**4*(2+(1+u)**2)*(4+(1+u)**4)/(16*(1-u*u+2*u)*((1-u*u)**2+4*u*u))
    check((1-X)**2*c**2-4*a*sn**2)
    for R in 1,X**2: check((R-a*(1+c))**2-sn**2*(R**2+2*R*a))
    check(X-c/(1+(1-t)*(1-u*u)/(1+u*u))**2)
    check(Y-(1+t*L)**2)
    check(Y-(1+t)**2/(1+u)**2)
    check(K-4/(1+u)**4)
    check(W-(1-K**-2)/(1-t**4))
    check((1-u)*(1+u)**3-4*u-(1-2*u-u*u)*(1+u*u))
    check(s.diff(L,u)-(u*u+2*u-1)/(2*(1+u)**2))
    signs(L-Q(1,2)+t/4,u,0,Q(5,12))
    change=1-K/(4*Y)
    D=(1+t)**2
    w=L+t/2+10*t**2/27
    mult=1+Q(8,5)*t**2
    for expr in [change-Q(57,20)*t,3*t-change,mult-Y**2*(1+D**-2)/2,2+Q(11,10)*t-2*t**2-4*w*mult]:
        signs(expr,u,0,Q(1,160))
    L=Q(1,2)-h/4
    lower=Q(0);prev=Q(1)
    for v,q in [(Q(11,10),57),(Q(13,10),41),(Q(8,5),25),(Q(2),10)]:
        R=(1-(v/(v+h*L))**4)/(1-(v/(v+h))**4)
        signs(2*R-1-Q(q,100)*h,h,0,Q(1,8))
        lower+=Q(q,100)*(prev-v**-4);prev=v**-4
    e=Q(8,15)*((1+Q(1,16))**8-1)
    assert lower>e
    print('small h<=1/8, gains',lower,'>',e)
    print('W symbolic and thin checks passed')
def large():
    # Polynomial numerator on u=(l+r*z)/(1+z).
    R,z=ring('z',QQ)
    for left,right in [(Q(1,17),Q(1,10)),(Q(1,10),Q(1,6)),(Q(1,6),Q(1,4)),(Q(1,4),Q(5,12))]:
        m=(1-left*left)//(2*left)
        u=QQ(left.numerator,left.denominator)+QQ(right.numerator,right.denominator)*z
        v=1+z
        b=v*v-u*u
        def f(j,d=False):
            n=b;den=b+2*j*v*u
            if d:n,den=n*(v+u),den*(v+u)+u*(v*v+u*u)
            assert min(den.values())>=0
            return n**4,den**4
        def add(A,B,c=1):
            a,b=A;x,y=B
            return a*y+c*x*b,b*y
        one=R.one,R.one
        if left<Q(1,6):
            E=(v+u)**8-v**8,15*v**8
        else:
            d=16*(b+2*u*v)*(b*b+4*u*u*v*v)*v**8
            E=d-b**4*(2*v**2+(v+u)**2)*(4*v**4+(v+u)**4),d
        assert min(E[1].values())>0
        if left==Q(1,4):
            assert m==1
            for i in [0,1]:
                D=add(add(f(i),f(i+1)),f(i,True),-2)
                if not i:D=add(D,E,QQ(-15,16))
                assert min(D[0].values())>0
                print('wide W, D',i,'numerator degree',D[0].degree())
        else:
            total=one
            for j in range(m+1):
                total=add(total,f(j+1),2 if j<m else 1)
                total=add(total,f(j,True),-2)
            rem=add(one,f(m+1),-1)
            res=add(total,(rem[0]*E[0],rem[1]*E[1]),-1)
            assert min(res[0].values())>0
            print('W prefix',left,right,'M',m,'numerator degree',res[0].degree())
def strong():
    a,b,c,q,v,L=s.symbols('a b c q v L')
    k=c+2*L*v+q*v*v
    check(s.diff(k**-2,v,2)-(24*(L*L-c*q)+20*q*k)/k**4)
    x=2*(a+b+c)+2*s.sqrt(2)*L-a
    y=x+a-b;z=x+a-c;d=a+b+c+2*L
    check(z-k.subs({v:s.sqrt(2),q:a+b}))
    check(x-d-(b+c+2*(s.sqrt(2)-1)*L))
    t=s.symbols('t')
    assert 1/(2*s.sqrt(2)) < s.sqrt(2)-1
    print('L chain identities passed')
def coverage():
    rows=[line.split() for line in (p/'wc_all.log').read_text().splitlines() if line.startswith('pass')]
    U=2**30
    assert int(rows[0][1])==U//80 and int(rows[-1][2])==U
    for left,right in zip(rows,rows[1:]):assert left[2]==right[1]
    for row in rows:
        lo,hi,n,mode=map(int,row[1:5]);assert lo<hi
        if hi<=41*U//512:assert (n,mode)==(0,1)
        elif hi<=U//8:assert (n,mode)==(2,0) and lo>=41*U//512
        else:assert (n,mode)==(1,0) and lo>=U//8
    print('W coverage leaves',len(rows),*[sum(int(row[j].split('=')[1]) for row in rows) for j in [-3,-2,-1]])
if __name__=='__main__':
    algebra();large();strong();coverage();print('PASS')
