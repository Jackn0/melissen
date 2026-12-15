from math import *
import itertools
def f(x):return (2*pi*x-1)*exp(-pi*x)
def h(x):return sum(f(n*n*x) for n in range(1,6))
def dh(x):return sum(pi*n*n*(2*pi*n*n*x-3)*exp(-pi*n*n*x) for n in range(1,6))
def d2h(x):return sum(pi*pi*n**4*(2*pi*n*n*x-5)*exp(-pi*n*n*x) for n in range(1,6))
def grid():
 for i in range(41):
    for j in range(i,61):
        x=1+i/100;y=1+j/100
        if h(x)+2*h(y)+sum(h(max(y,1/sin(pi/k))) for k in range(4,20))>.5:
            yield x,y
def mix(x,y,r):
    H=sqrt(x*y-1)
    t=r*H
    D=x*y-t*t
    z=0
    for m in range(1,7):
        for n in range(1,7):
            nm=m*n
            s=x*m*m+y*n*n
            for w in (-1,1):
                q=(s+w*2*t*nm)/D
                z+=-dh(q)*(2*w*nm+2*t*q)/D
    return z/max(1e-9,t)
def ratios(x,y,r):
    H=sqrt(x*y-1)
    t=r*H
    D=x*y-t*t
    a=x/D;b=y/D;c=-t/D;q0=a+b+2*c
    for a,b in ((a,b),(b,a)):
        loss=2*(b+c)*dh(q0)
        leak=0
        for m in range(1,5):
            for n in range(1,5):
                if gcd(m,n)>1:continue
                u=m+n
                q=a*u*u+b*n*n+2*c*n*u
                leak+=dh(q)*4*n*(a*u+c*n)
        yield (leak/loss,x,y,r,a,b,c)
if __name__=='__main__':
    import signal
    signal.alarm(30)
    print('xy',max((x*y,x,y) for x,y in grid()))
    print('x',max(grid()))
    print('mix',min((mix(x,y,r),x,y,r) for x,y in grid() if x*y>1 for r in (.001,.25,.5,.75,.9,1)))
    print('leak',max(row for x,y in grid() if x*y>1 for r in (.001,.25,.5,.75,.9,1) for row in ratios(x,y,r)))
