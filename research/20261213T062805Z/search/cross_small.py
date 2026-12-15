"""Exact periodic integral constants for the crossing potential."""
from math import isqrt
from fractions import Fraction as F
N=4096;T=1<<52;D=128
count=[0]*(N+1);count[1]=1
def visit(a,b,c,s):
    k=a+b+c+2*s
    if k>N:return
    count[k]+=2
    visit(a,b,k,a+b+s);visit(b,c,k,b+c+s);visit(c,a,k,c+a+s)
visit(0,1,1,1)
pi0=4*sum(F((-1)**j,(2*j+1)*b**(2*j+1)) for j in range(32) for b in (2,3))
pi1=pi0+4*sum(F(1,65*b**65) for b in (2,3))
Al=int(4*T/pi1);Ah=int(4*T/pi0)+1
S=P=0
def check(v):
    if not v:raise ArithmeticError()
for j in range(1,N):
    S+=count[j]
    Al-=count[j]*(T//(j*j)+1)
    Ah-=count[j]*(T//(j*j))
    P+=count[j]*(isqrt(T*T//j)+1)
    check(Al>=0)
    for k in range(j*D,(j+1)*D):
        L=Al*k*k+S*T*D*D
        U=Ah*(k+1)**2+S*T*D*D
        J=(isqrt(T*T*(k+1)//D)+1)*P-S*T*T
        check(4*J*D*D<=L*T)
        check((20*L)**20*D**27>=(11*T*D*D)**20*(k+1)**27)
        check((10*U)**20*D**27<=(13*T*D*D)**20*k**27)
x=F(1,25)
check(x**13<=(F(2,125)**10))
margin=(1-F(5,4)*x*(1+x)**5-4*x*x)/(1+2*x+2*x*x)**2-F(2,3)-F(3,2)*x-F(15,8)*F(2,125)
check(margin>F(1,30))
print('PASS',D*(N-1),'intervals, margin lower bound',margin)
