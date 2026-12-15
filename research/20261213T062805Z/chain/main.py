"""Top/bottom chains. Rigorous rational bounds for h=h0 (h0<=4) or h>=h0 (h0>=5)."""
from fractions import Fraction as R
from math import isqrt
from collections import Counter
from functools import lru_cache
import sys

L0=R(22)
M=10**7
def sqlo(x):
    return R(isqrt(x.numerator*M*M//x.denominator),M)
def sqhi(x):return sqlo(x)+R(1,M)
def beta(p):
    a=sqlo(p)
    return 2*a/(1+a)
@lru_cache(maxsize=20000)
def D(x,p):
    # atanh((1-x)/(1+x)) <= z+z^3/[3(1-z^2)]
    z=(1-x)/(1+x)
    return (1+x)/4-p*p/(1+x)*(1+z*z/(3*(1-z*z)))
def endcap(p,d):
    # center height in a disk triangle, multiplied by cos /2, give a radius lower bound
    return max(p,p+(R(866,1000)*p-2*d) / (sqhi(1+d*d) if R(866,1000)*p>=2*d else sqlo(1+d*d)))
def delta(d):
    v=sqhi(1+d*d)
    return 2+d/(1+v)+d/v
def guard(p,t):
    return 2*sqlo(p*t)

def test(box,h0):
    (p,P),(d,D1),(x,X),(y,Y)=box
    w=min(D1,R(2,L0))
    if d*L0>1:w=min(w,d/(L0*d-1))
    e=(w+D1)/(1-w*D1)
    if d:e=min(e,1/d)
    H=2+2*e/L0
    F=H/2-p+p*p/(2*H)
    if F<=p:return 'H'
    x=max(x,endcap(p,w))
    y=max(y,endcap(p,D1))
    if x>X or y>Y:return 'corner'
    if h0<=4:
        # h0<=4 means using exactly this size.
        x=max(x,1-h0*w)
        y=max(y,1-h0*D1)
        if x>X or y>Y:return 'M'
    C=e*(1-p)
    u,v=guard(x,p)-C,guard(y,p)-C
    if d and (1-y)<v*d:return 'smallB'
    if v>0:Y=min(Y,1-v*d)
    if y>Y:return 'smallY'
    A=D(x,P)
    B=D(y,P)
    if not 0<A<R(1,2) or not 0<B<R(1,2):raise ArithmeticError("D")
    b=beta(p)
    def line(z):return p+b*(z-p)
    def surplus(a):return a*line(F)-(F**2-p*p)
    # Common charge, independent of b's exact value.
    val=A*2*(1-X)+B*delta(d)*(1-Y)-(1-p*p)
    common=line(x)+line(y)-C
    m=min(A,B)
    if surplus(m)>=0 and val+m*common+(A-m)*u+(B-m)*v+h0*surplus(m)>0:
        return 'min'
    if d and surplus(A)>=0 and val+A*common+(B-A)*((1-y)/d if A>=B else (1-Y)/D1)+h0*surplus(A)>0:
        return 'B'
    if d and surplus(A)>=0:
        q=1/(D1+sqhi(1+D1*D1))**2
        direct=sum(max(0,min(q**(2*j)*(1-Y**2),q**(2*j)-P*P)) for j in range(3))
        if A*(common-(1-y)/d+2*(1-X))+h0*surplus(A)+direct>1-p*p:return 'direct'
    return None

def run(h0,p0,L):
    global L0
    L0=R(L)
    st=Counter()
    def node(box,depth=0):
        reason=test(box,h0)
        if reason:
            st[reason]+=1
            return
        if depth>65:raise ValueError(tuple((float(a),float(b)) for a,b in box))
        i=max(range(4),key=lambda i:(box[i][1]-box[i][0])*(8,1,1,1)[i])
        a,b=box[i]
        t=(a+b)/2
        st['split']+=1
        st['depth']=max(st['depth'],depth+1)
        node(box[:i]+[(a,t)]+box[i+1:],depth+1)
        node(box[:i]+[(t,b)]+box[i+1:],depth+1)
    node([(R(p0),R(3,5)),(R(0),R(1)),(R(p0),R(1)),(R(p0),R(1))])
    if sum(st.values())!=st['depth']+2*st['split']+1:raise ArithmeticError('leaf count')
    print('OK',h0,p0,L,dict(st),flush=True)
if __name__=='__main__':
    if len(sys.argv)==1:
        for h in range(1,6):run(h,'12/25','21')
    else:run(int(sys.argv[1]),sys.argv[2],sys.argv[3])

