"""Symbolic and integer cross-checks of the arc-length, convexity and strip identities."""
from pathlib import Path
from fractions import Fraction as F
import re
import sympy as s
d=Path(__file__).resolve().parent.parent/'search'
x,y,z,R,D,q,t,pi,g=s.symbols('x y z R D q t pi g',positive=True)
u=s.sqrt(x*y+x+y)
X,Y=s.symbols('X Y',positive=True)
H=(4*u**3*s.hessian(u,(x,y))).applyfunc(s.simplify)
assert s.simplify(H.det()-4*u*u)==0
v=u.subs({x:X,y:Y})
tang=v+s.diff(v,X)*(x-X)+s.diff(v,Y)*(y-Y)
assert s.simplify(2*tang*v-(x*(1+Y)+y*(1+X)+X+Y))==0
assert s.factor(x**(-2)-(3/y**2-2*x/y**3))==(x-y)**2*(2*x+y)/(x**2*y**3)
print('Hessian, affine majorant and one-dimensional minorant passed.')
for finite in ((x,y),(x,y,z)):
    h=s.sqrt(x*y) if len(finite)==2 else s.sqrt(x*y*z/(x+y+z))
    gap=sum(v*(h-v*s.atan(h/v)) for v in finite)
    assert s.simplify(s.diff(gap,x)-2*(h-x*s.atan(h/x)))==0
    print(len(finite),'finite-radius gap derivative passed.')
m,S,C,V,L=s.symbols('m S C V L',positive=True)
B=(2/pi-s.Rational(1,2))*R**2+q**2/2-L
H=2*R*D/pi-R**2-S+(m+1)*q**2-V
res=H-D/R*B-C
sealed=D/(2*R)*(R**2-q**2+2*L)-(R**2-q**2)-(S-m*q**2+C)-V
assert s.cancel(res-sealed)==0
print('Sealed-strip excess identity passed, including correction.')
assert F(55,100)*9-F(18,100)*11-F(295,100)==F(2,100)
todo=[(0,1,1,4)]
knots={128}
while todo:
    a,b,c,k=todo.pop()
    assert 2*(a*a+b*b+c*c+k*k)==(a+b+c+k)**2
    if k>128:continue
    if k>16:knots.add(k)
    for p,q,r in ((a,b,c),(b,c,a),(c,a,b)):
        assert 2*(q+r+k)-p>k
        todo.append((q,r,k,2*(q+r+k)-p))
table=[int(x) for x in re.findall(r'^ \{(\d+),', (d/'strip_mix.cpp').read_text(),re.MULTILINE)]
assert table==sorted(knots)
print('Descartes reflection, thresholds',table)
for name in ('arc_small28','arc_convex128'):
    lines=(d/(name+'.log')).read_text().splitlines()
    n=sum(int(re.search(r'graphs=(\d+)',line).group(1)) for line in lines)
    assert n==38291 and len(lines)==8
    count=max(int(re.search(r'largest_count=(\d+)',line).group(1)) for line in lines)
    print(name,n,count)
for name in ('arc_large','strip_mix'):
    lines=(d/(name+'.log')).read_text().splitlines()
    count=0
    for line in lines:
        a,b,c,h,e=map(int,re.search(r'splits (\d+) outside (\d+) direct (\d+) slope (\d+) depth (\d+)',line).groups())
        assert a+1==b+c+h
        count+=c+h
    print(name,len(lines),'checks',count,'accepted leaves')
assert not (16*(1<<60)**2 >= 1<<128)
print('PASS')
