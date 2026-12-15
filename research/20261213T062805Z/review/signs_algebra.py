"""Symbolic cross-checks of the four contact-pressure arguments."""
import sympy as s
Q=s.Rational
def zero(*exprs):
    for f in exprs:
        assert s.cancel(f)==0,s.factor(f)
def delta(f):
    return f.subs(j,j+1)+f.subs(j,j-1)-2*f
j,x,y,h,c,t,d,l,A,B,C,P=s.symbols('j x y h c t d l A B C P',positive=True)
# Three tangent obstacles. Eliminate the opposite curvature.
r=s.symbols('r',positive=True)
D=1+c
mu=D*(1-c-r)/2
L=l+c+r
K=l+D*j**2+2*L*j
V=D*j*(j+1)*(D*j*(j-1)+(4*j+2)*(l+c)+(4*j-1)*r)/6
Q1=D*(2*(l+c)+r)
S=L**2-D*l-c
zero(delta(K)-2*D,delta(V)-D**2-2*D*K+2*mu,V.subs(j,1)-Q1,V.subs(j,0))
zero(K*(K-1)-6*V + (c+5*c*c+3*D*r)*j**2-((4*(l-1)-2*c)*L+3*D*r)*j-l*l+l-4*S*j*j)
zero(s.diff((l+c+(1+d)*r)*4/(1+d)**2,d).subs(d,0)*D/4+Q1)
a=x*x*y;b=x*x*(1-y)
H=s.sqrt(1+x*x*y*(1-y))
ss=x*(H-x);cc=1+x*x-2*x*H
zero(ss**2-a*b-cc*(a+b),1-a-b-cc-2*ss)
print('L shape, quartic chain recurrence and chained inequality passed.')
# Wedge, opening obstacle disk.
b=h**2;D=1+b
mu=(1-b)/2
K=D*j**2+2*h*j
Q1=h*(1+h)**3/2
V=D**2*j**2*(j**2-1)/6+2*D*h*j*(j**2-1)/3+(b**2+3*b)*j*(j-1)/2+j*Q1
zero(delta(K)-2*D,delta(V)-D**2-2*D*K+2*mu,V.subs(j,1)-Q1,V.subs(j,0))
zero(6*V-K*(K-1)-(4*b+2*b**2)*j*j-(h+5*h**3)*j)
q=(2*(1/h+s.sqrt(1-mu*d))/(2/h+h*d))**2
zero(s.diff(q,d).subs(d,0)+Q1)
print('W external disk chain and leading loss passed.')
# Wedge, opening wall. Use the actual perturbed horizontal distances.
si=(1-b)/(1+b);co=2*h/(1+b);cot=co/si;ct2=(co**2-si**2)/(2*si*co)
mu=(1+b)/4
zero((ct2-mu*cot)*co+(1-mu)*si-mu)
def q(z,m,t0):
    return z**4/6+(Q(1,3)-m)*z**2+t0*(t0**2-1)*z/12
def wall(m,t0):
    k=j+t0
    V=q(k,m,t0)
    k0=k-1
    def bdot(k):return -q(k,m,t0)/(2*k)
    kj=k+d*bdot(k);km=k0+d*bdot(k0)
    g=s.sqrt(1-m*d+d/2)*(kj*s.sqrt(1-d*km**2/2)-km*s.sqrt(1-d*kj**2/2))
    zero(s.diff(g,d).subs(d,0),V/k-q(k0,m,t0)/k0-(k*k0+1)/2+m)
wall(mu,h)
wall(mu,1/h)
zero(q(1/h,mu,1/h)-(1/b**2-1)/4,q(h,mu,h),q(1+h,mu,h)-(1+h)**3/4)
k=j+h
zero(6*q(k,mu,h)-k*k*(k*k-1)-(1-b)*k*(3*k-h)/2)
zero(mu/(2*h)-(1+h)**2/(8*h)+Q(1,4))
zero(2*(1+b)*(1+h)-(1+h)**2-b-1-2*h**3)
print('W opened wall geometry, both chains, paired weights passed.')
# Triangle. u=x, v=y.
a=2*x/(1-x*x);b=2*y/(1-y*y)
mu=(1-1/(a*b))/2
dx=1/(2*b)-1/(2*a)
dr=(1-x*x)*(1+x/b)/4
nu=lambda u:(1+u*u)/(4*u*u)-mu
zero(dx-((a-1/a)/2-mu*a),4*x*(dx-a*dr)-4*(dr-mu*x*x)+2*(1-x*x),dr/x**2-nu(x))
zero(q(1/x,mu,1/x)-nu(x)/x**2)
wall(mu,1/x)
w=(1-x*y)/(x+y)
M=mu/(1-w**4)
N=lambda u:nu(u)*u**4/(1-u**4)
Nxy=lambda x,y:x*x*(2*y+x*(1-y*y))/(8*y*(1+x*x))
D=(x**3*y**3-2*x*x*y*y+x*x+3*x*y+y*y)/(4*(1+x*x)*(1+y*y))
zero(M-(x+y)**4/(8*x*y*(1+x*x)*(1+y*y)),N(x)-Nxy(x,y),M-N(x)-N(y)-D)
z=(1-y)/x
L=y*y*(2*x+y*(1-x*x))*((1+y)*z-2*y)/(8*(1+y*y)*(x+y))
F=lambda u:A*u**2+B+C*u
zero(L-N(y)*(w-y),x*x*F(y)-y*y*F(x)-(x-y)*(B*(x+y)+C*x*y))
zero(N(x)*(1-4*x**4/(1+x*x)**2)-nu(x)*x**4*(1+3*x*x)/(1+x*x)**3)
print('T tangency equations, angle coefficients and cancellation passed.')
assert Q(616,1000)**10>Q(1,128) and 128**7>800**5
assert Q(149,100)*Q(616,1000)<Q(127,128)*Q(256,257)*Q(8,9)*Q(19,18)
assert Q(55,100)**10>Q(1,400) and 400**7*228**5>10**30
assert Q(399,400)*Q(20,21)*Q(43,42)/3>Q(58,100)*Q(55,100)
print('Small-threshold constants passed.')
