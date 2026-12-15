"""Algebra cross-checks for the arbitrary-edge multiplier asymptotic."""
from pathlib import Path
import subprocess,sys
import sympy as s
I,j,D,L,C,S,K,E=s.symbols("I j D L C S K E")
M=s.Matrix([[1,-I,-1],[-I,1,-1],[-1,-1,1]])
w=M.inv()*s.Matrix([-2,-2,-2])
assert all(s.cancel(u-v)==0 for u,v in zip(w,[4/(1+I),4/(1+I),2*(3-I)/(1+I)]))
assert [s.diff(u,I).subs(I,1) for u in w]==[-1,-1,-2]
print('Lorentz Gram and derivatives',s.factor(M.det()),[-1,-1,-2])
def diff(f):return s.expand(f.subs(j,j+1)+f.subs(j,j-1)-2*f)
k=D*j*j+L*j+C
dk=-D**2*j**4/6-D*L*j**3/3+(S-D*C-D**2/3)*j**2+K*j+E
assert s.expand(diff(k)-2*D)==0
assert s.expand(diff(dk)-(2*S-D**2-2*D*k))==0
R,Z=s.symbols("R Z")
prev=k.subs(j,j-1);dprev=dk.subs(j,j-1)
root=k*prev+R*(k+prev)
droot=dk*(prev+R)+dprev*(k+R)+Z*(k+prev)
assert s.Poly(root,j).LC()==D**2 and s.Poly(root,j).degree()==4
assert s.Poly(droot,j).LC()==-D**3/3 and s.Poly(droot,j).degree()==6
assert s.simplify(s.limit(-2*dk/k**3*j**2,j,s.oo)-1/(3*D))==0
print('Exact second differences and downstream leading coefficients passed')
A,B,t=s.symbols('A B t',positive=True)
cos=((A+t)**2+(B+t)**2-(A+B)**2)/(2*(A+t)*(B+t))
area=2*s.sqrt(A*B*t*(A+B+t))/((A+t)*(B+t))
assert s.cancel(cos**2+area**2-1)==0
assert s.simplify(s.limit(area,A,s.oo)-2*s.sqrt(B*t)/(B+t))==0
print('Triangle and wall speeds passed')
p=Path(__file__).resolve().parent/'tail'
v=subprocess.run([sys.executable,'-B',p/'check.py'],check=True,timeout=100,stdout=subprocess.PIPE)
assert v.stdout==(p/'check.log').read_bytes()
print('tail certificate exact replay',v.stdout.decode().strip())
print('PASS')
