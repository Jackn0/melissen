"""Exploratory Decimal evaluation of SL2-stretched critical Gaussian."""
from decimal import Decimal as d, getcontext
from functools import lru_cache
getcontext().prec=42
pi=d("3.141592653589793238462643383279502884197169399375105820974")
@lru_cache(maxsize=2048)
def I(n,z):
    if z<80:
        a=1 if n==0 else z/2
        r=a;u=z*z/4
        for j in range(1,255):
            a*=u/(j*(j+n));r+=a
            if abs(a)<d('1e-46')*r:break
        return r*(-z).exp()
    else:
        a=d(1);r=a
        for j in range(1,161):
            a*=((2*j-1)**2-4*n*n)/(8*j*z);r+=a
            if abs(a)<d('1e-46'):break
        return r/(2*pi*z).sqrt()
def asin(x):
    if x>d('.72'):return pi/2-asin((1-x*x).sqrt())
    a=x;r=x
    for j in range(1,255):
        a*=x*x*(2*j-1)**2/((2*j)*(2*j+1));r+=a
        if a<d('1e-46')*x:break
    return r
def phi(q,rho):
    y=q*pi/rho;z=(rho*rho-1)*y/2
    return ((2*(z+y)-1)*I(0,z)-2*z*I(1,z))*(-y).exp()
def h(x):
    tot=d(0)
    if x<1:return d(".5")-sum(2*pi/(x*x.sqrt())*k*k*(-pi*k*k/x).exp() for k in range(1,12))
    return sum((2*pi*k*k*x-1)*(-pi*k*k*x).exp() for k in range(1,12))
def psi(a,b,rho):
    a=d(a);b=d(b);rho=d(rho)
    c=(a*b-1).sqrt();alpha=asin(1/(a*b).sqrt())
    val=alpha/(2*pi)
    m=0
    while pi*a*m*m<105*rho:
        n=int(m==0)
        while True:
            q=a*m*m+b*n*n+2*c*m*n
            if pi*q>105*rho:break
            val-=phi(q,rho)/(1 if m*n else 2)
            n+=1
        m+=1
    return val
if __name__=='__main__':
 import signal
 signal.alarm(50)
 for a in [2,3,5,10,50,100,1000]:
    for k in [1,2,4,8,12,16]:
        v=psi(a,a,a*k);x=h(d(k))/pi
        print(a,k,float(v),float(x/a),float(a*v/x))
