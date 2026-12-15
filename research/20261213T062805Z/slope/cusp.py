"""Integer bound on highly unequal regions, via the two-wall strip integral."""
from math import isqrt
from fractions import Fraction as F
import sys

def check(K=1024,low=65,high=75,W=180):
    assert K%4==0 and W<=181
    # w <= 1/W, q(1) <= (1+2/W)^2.
    L=K//4; U=int(F(K*(W+2)**2,W**2))+1
    # Machin-free: pi/4=atan(1/2)+atan(1/3), 32 terms underestimate.
    lo=4*sum(F((-1)**i,(2*i+1)*d**(2*i+1)) for i in range(32) for d in [2,3])
    hi=lo+4*sum(F(1,65*d**65) for d in [2,3])
    T=1<<52
    def floor(a):return a.numerator//a.denominator
    def ceil(a):return -floor(-a)
    q=[];count=[0]*(U+1)
    count[1]=1
    def visit(a,b,c,h):
        k=a+b+c+2*h
        if k>U:return
        count[k]+=2
        visit(a,b,k,h+a+b);visit(a,c,k,h+a+c);visit(b,c,k,h+b+c)
    visit(0,1,1,1)
    start,stop=floor(4*T/hi),ceil(4*T/lo)
    A=B=C=0
    for j in range(1,U+1):
        if count[j]:
            C+=count[j];A+=count[j]*(T//(j*j));B+=count[j]*(T//(j*j)+1)
        if j<L:continue
        # J=sum((j/k)^.5-1)+ ; P=4j^2/pi-sum((j/k)^2-1)+
        J=sum(count[k]*isqrt(T*T*j//k) for k in range(1,j+1) if count[k])-T*C
        q.append((J,J+C,(start-B)*j*j+T*C,(stop-A)*j*j+T*C,C))
    a,b=1.,0.
    for l,h in zip(q,q[1:]):
        C=h[4]*T
        loN=2*(W*l[0]-2*C)
        hiN=2*(W*h[1]+C)+T
        loD=W*(l[2]+4*l[0])-6*h[3]
        hiD=W*(h[3]+4*h[1])+3*h[3]+3*T//2
        if not (loD>0 and 300*loN>=low*hiD and 300*hiN<=high*loD):
            raise ArithmeticError((3*loN/hiD,3*hiN/loD))
        a=min(a,3*loN/hiD); b=max(b,3*hiN/loD)
    print("verified",L,U,K,W,low,high,"display only",a,b)
if __name__=='__main__':
    check(*map(int,sys.argv[1:]))

