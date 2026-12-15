"""Rational checker. No floating input and no root-finding in this verification."""
from pathlib import Path
import json
import sys
from math import isqrt
from fractions import Fraction as F
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'20261213T062805Z/review/reembed'))
from obstruction import angle_sign, check, erase
Q=10**28

def enclose(shape,faces,hints):
    k,w=hints
    check(len(k)==len(w) and len(faces)==2*len(k)+1)
    ext=[F(x)*Q for x in shape]
    check(len(ext)==3 and all(a>0 and a.denominator==1 for a in ext))
    check(all(x>0 for x in k+w))
    pair=[]
    for sign in (-1,1):
        K=list(map(int,ext))+[a*(10**14+sign*b) for a,b in zip(k,w)]
        for i in range(3,len(K)):
            check(K[i]>0)
            angle_sign(faces,K,i,sign>0)
        pair.append(K)
    return pair

def root(a,b,c,upper):
    return a+b+c+2*(isqrt(a*b+b*c+a*c)+(not upper))

def val(K,faces,upper,q=150):
    sq=lambda k:F(Q**2,k**2)
    base=sum(map(sq,K[3:]))
    best=[sq(root(*(K[u] for u in t),upper)) for t in faces]
    def worth(k):return max(F(0),sq(k)-F(1,q*q))
    def add(a,b,c):
        d=root(a,b,c,upper)
        if d>=Q*q:return F(0)
        return worth(d)+add(a,b,d)+add(a,c,d)+add(b,c,d)
    decorated=sum(map(worth,K[3:]))+sum(add(*(K[u] for u in t)) for t in faces)
    return base,base+max(best[-2:]),base+max(best),decorated

def fmt(z,upper=False):
    u=(z*10**13).__floor__()+int(upper)
    return ('-' if u<0 else '')+str(abs(u)//10**13)+'.'+str(abs(u)%10**13).zfill(13)

def verify(case):
    f=tuple(tuple(t) for t in case['faces'])
    ring=tuple(case['ring'])
    x=case['x']
    shape=case['shape']
    check(len(f)==21 and len(case['hints'])==3)
    graphs=[f,*erase(f,13,x,ring)]
    print("exterior curvatures",shape,"removed vertex",x,"adjacent",ring)
    totals=[]
    for j,ff in enumerate(graphs):
        lo,hi=enclose(shape,ff,case['hints'][j])
        if j==0:
            check(lo[x]>max(hi[:x]+hi[x+1:]))
            check(hi[x]<150*Q)
        q=val(hi,ff,False),val(lo,ff,True)
        check(all(a<=b for a,b in zip(*q)))
        totals.append(q)
        print("graph",j)
        for t in ([0,3] if j==0 else [1,2,3]):
            print(('original','refill on new faces','refill anywhere','decorated threshold 1/150')[t],fmt(q[0][t]),fmt(q[1][t],True))
    old=totals[0]
    for new in totals[1:]:
        check(new[1][1]<old[0][0] and new[0][2]>old[1][0])
    check(max(new[0][3] for new in totals[1:])>old[1][3])
    print("PASS")
if __name__=='__main__':
    for case in json.loads(Path(__file__).with_name("hints18.json").read_text()):
        verify(case)

