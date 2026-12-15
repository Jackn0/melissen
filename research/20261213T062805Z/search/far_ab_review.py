"""Independent symbolic and rational checks of four/FAR_AB.md."""
import sympy as S
from math import factorial as fac
from fractions import Fraction as Q
def check(v):
    if not v:raise ValueError('mismatch')
a,b,c,k,d,h=S.symbols('a b c k d h')
L=a+b
x=(a-b)/L;z=2/L
T=1+2*c*z-x*x-z*z
q=(x-k)**2+z*z
D=lambda f:S.cancel(L*L*S.diff(f,a,b))
for f,v in [(x,2*x),(z,2*z),(q,6*q+8*k*(x-k)+2*k*k-2),(T,2*T-4*(x*x+z*z))]:
    check(S.cancel(D(f)-v)==0)
A=d*S.log(z)-h*S.log(q)
gxx=L*L*(S.diff(A,a)*S.diff(A,b)+S.diff(A,a,b))
R=(d-1)*(d-2)+(4*h*(d-1)*k*(x-k)+2*h*(1-k*k))/q-4*h*(h+1)*(1-k*k)*(x-k)**2/q**2
check(S.cancel((gxx-R).subs(h,d-Q(1,2)))==0)
print('coordinate identities passed')
d=Q('1.306');h=d-Q(1,2);l=Q('1.3056');v=Q('15.7')
check((l-1)*(l-2)<Q('-.212') and 4*h*(d-1)<Q('.987'))
check(Q('-.212')+Q('.987')/5<Q('-.014'))
check(Q('-.212')+Q('1.612')/25<Q('-.147'))
check(Q(7,5)**5<Q('1.8')**3)
check((Q('.147')+Q('1.8')*Q('.014'))/Q('2.8')>Q('.061'))
check(2**4*Q('.58')**5>1)
check((4*Q('.58')*(1+1/v))**2*Q(22,14)<Q('3.2')**2)
check(d+Q('2.8')*h<Q('3.6'))
check(d*(d+1)+Q('5.6')*d*h+Q('2.8')**2*h*(h+1)+8*h<27)
check(Q('3.6')/v+Q('1.4')<Q('1.64'))
check(27/v**2+Q('16.08')/v+Q('1.96')<Q('3.2'))
check(Q(7,5)**4/12+2*Q(6,5)**2/v**2<Q('.334'))
check(Q('.334')+2*Q('1.64')*Q('.98')/v+Q('3.2')/v**2<Q('.56'))
check(v**31<Q('2.37')**100)
check(sum(v**k/fac(k) for k in range(30))>6500000)
check(Q('.56')*Q('3.2')*v**4*Q('2.37')/(6500000-32)<Q('.041'))
print('distance, frequency and exponential bounds passed')
