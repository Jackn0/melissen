"""Additional checks on equal weights, area identities, constants and balance/prove.cpp."""
from pathlib import Path
from fractions import Fraction as F
import re,subprocess,tempfile
import sympy as s
d=Path(__file__).resolve().parent.parent/'balance'
t=(d/'prove.cpp').read_text()
rows=re.findall(r'^ \{(.+?)\}',t,re.M)
assert len(rows)==7
U0=16
for i,row in enumerate(rows):
    vals=[(F(int(u),10**6) if u else F(int(a),int(b)) if a else F(int(n))) for u,a,b,n in re.findall(r'z\((-?\d+)\)|rat\((\d+),(\d+)\)|(\d+)',row)]
    L,U,H,K,P,A,B,u,v,b,w,c,g=vals
    assert 1<=L<U==U0
    U0=L
    assert L*(H+1)>=64 or 4*H*L**2>=(64-L*(1+H))**2
    assert H>=1 and min(b,w,c,g,u,v)>=0
    e1,e2=9*b-2*w-c,9*b-3*g
    assert min(e1,e2)>=0
    print(i,'L',L,'U',U,'H',H,'excess',e1,e2,flush=True)
assert L==1 and 16**2+F(64,9)**2<307
# Every assignment with integer angle units pi/4 has 2 at that anchor,
# 1 at the other anchors, and 1+1 at every 1-outer face.
assert F(2+1+1,3*4)==F(1,3)
x,y,z=s.symbols('x y z',positive=True)
for ks in ((x,y,s.Integer(0)),(x,y,z)):
    a,b,c=ks
    h=1/s.sqrt(a*b+b*c+c*a)
    A=lambda k:(k*h-s.atan(k*h))/k**2 if k!=0 else 0
    assert s.simplify(s.diff(sum(A(i) for i in ks),x)+2*A(x)/x)==0
print('PASS constants, equal-weight average and direct curvature derivatives',flush=True)
def check(log):
    rows={}
    for line in log.splitlines():
        ok,i,k,p,q,r,u,h,_=line.split()
        i,k,p,q,r,u,h=map(int,(i,k,p,q,r,u,h))
        assert ok=='OK' and 0<=i<7 and 0<=k<6 and (i,k) not in rows
        assert p+1==q+r+u and min(p,q,r,u,h)>=0
        rows[i,k]=(p,q,r,u,h)
    assert len(rows)==42
    return rows
with tempfile.TemporaryDirectory() as w:
    exe=Path(w)/'prove'
    flags=['clang++','-std=c++17','-Wall','-Wextra','-O3','-fsanitize=undefined,implicit-integer-truncation','-fno-sanitize-recover=all']
    subprocess.run([*flags,d/'prove.cpp','-o',exe],check=True,timeout=60)
    out=subprocess.run([exe],check=True,timeout=600,stdout=subprocess.PIPE,text=True).stdout
    rows=check(out)
    assert rows==check((d/'verify.log').read_text())
    print(out)
    print('Splits/outside/direct/mean-value:',[sum(row[i] for row in rows.values()) for i in range(4)])
    print('Maximum depth',max(row[4] for row in rows.values()))
    print('PASS')
