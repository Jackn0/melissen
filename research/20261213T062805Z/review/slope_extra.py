"""Independent verification in the thin-shape sector. Integer bends by Descartes reflection, half-step thresholds."""
from math import isqrt
from fractions import Fraction as F
from collections import Counter
# pi=16 atan(1/5)-4 atan(1/239)
def arc(x,n):
    return sum(F((-1)**i,(2*i+1)*x**(2*i+1)) for i in range(n))
pmin=16*arc(5,24)-4*arc(239,9)
pmax=16*arc(5,25)-4*arc(239,8)
DEN=10**25
flo=lambda x:x.numerator//x.denominator
ce=lambda x:-flo(-x)
p1,p2=flo(4*DEN/pmax),ce(4*DEN/pmin)
W=180
assert 2*W**2<256**2
maxK=1047
assert F(1024*(W+2)**2,W**2)<maxK
v=Counter({1:1})
stack=[(0,1,1,4)]
while stack:
    x,y,z,k=stack.pop()
    if k>maxK:continue
    assert (x+y+z+k)**2==2*(x*x+y*y+z*z+k*k)
    v[k]+=2
    for a,b,c in ((x,y,z),(y,z,x),(z,x,y)):
        h=2*(k+b+c)-a
        assert h>k
        stack.append((b,c,k,h))
print("Distinct bends and multiplicity",len(v),sum(v.values()))
# For t=m/2 use the first m//2 bends. Each entry in units DEN.
def point(m):
    u=0;tmp=0;J=0
    for k,c in v.items():
        if 2*k>m:continue
        u+=c
        tmp+=(DEN//(k*k))*c
        J+=c*(isqrt(DEN*DEN*m//(2*k))-DEN)
    # P(0)=t²(4/pi - sum(1/k²))+u
    P=(p1-tmp-u)*m*m//4+u*DEN
    L=(p2-tmp)*m*m//4+u*DEN+1
    # I=(P(0)+4J)/3
    return P,L,J,J+u,(P+4*J)//3,(L+4*(J+u))//3+1,u
z=point(2*256);a=F(1);b=F(0)
for m in range(2*256+1,2*maxK+1):
    o=z;z=point(m)
    hiD=W*z[5]+z[1]+DEN//2;loD=W*o[4]-2*z[1]
    assert loD>0
    loN=2*(W*o[2]-2*z[6]*DEN);hiN=2*(W*z[3]+z[6]*DEN)+DEN
    a=min(a,F(loN,hiD));b=max(b,F(hiN,loD))
assert a>F(65,100) and b<F(75,100)
print('Certified window',flo(10**7*a),ce(10**7*b),'units 1e-7')
print('PASS')
