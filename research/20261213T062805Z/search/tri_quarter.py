"""Rational Bernstein certificate for the T octahedron at t >= 1/4."""
import sympy as s
from math import comb, factorial
from collections import Counter
x,y=s.symbols("x y")
d=1+x+y-x*y
u=1-x*y
z=(1-x-y-x*y)/d
rx=(1+y)*u/((1+x)*d)
ry=(1+x)*u/((1+y)*d)
rz=(1+x)*(1+y)*d/(4*u)
def q(x):
    return (1-x)**2/(1+x)**2
def w(x,r):
    return s.cancel((1-r*r)/(1-q(x)**2))
def coeff(w):
    num,den=s.cancel(w).as_numer_denom()
    if den.subs({x:0,y:0})<0:num,den=-num,-den
    print("positive denominator",s.factor(den))
    return s.Poly(num,x,y)
def bern(P):
    n,m=P.degree_list()
    mat=[[0]*(m+1) for _ in range(n+1)]
    for (i,j),v in P.terms():
        h=int(v)*factorial(i)*factorial(n-i)*factorial(j)*factorial(m-j)*(2**(n+m-i-j))
        for a in range(i,n+1):
            for b in range(j,m+1):
                mat[a][b]+=h*comb(a,i)*comb(b,j)
    return mat
def cut(A):
    L=[];R=[]
    for row in A:
        left=[];right=[]
        for _ in range(len(row)):
            left.append(row[0]<<(len(row)-1))
            right.append(row[-1]<<(len(row)-1))
            row=[a+b for a,b in zip(row,row[1:])]
        L.append(left);R.append(right[::-1])
    return L,R
def transpose(A):
    return list(zip(*A))
def split(A):
    return [transpose(t) for R in cut(A) for t in cut(transpose(R))]
def rec(aa,bb,zbound,xbound,dep,stat):
    if max(map(max,zbound))<0 or max(map(max,xbound))<0:stat["outside"]+=1;return
    if min(map(min,aa))>=0:stat["direct"]+=1;return
    if min(map(min,bb))>=0:stat["strong"]+=1;return
    assert dep<15
    for args in zip(*map(split,[aa,bb,zbound,xbound])):
        rec(*args,dep+1,stat)
    stat["maxdepth"]=max(stat["maxdepth"],dep+1)
if __name__=="__main__":
    assert s.cancel((1-x*x)*(1-rx)/(2*x)+(1-y*y)*(1-ry)/(2*y)-2*u/d)==0
    assert s.cancel(rx*ry-u*u/d**2)==0
    assert s.cancel((1+y)*(1+z)/(2*(1+x))-rx)==0
    A=coeff(w(x,rx)+w(y,ry)+w(z,rz)-2)
    B=coeff(w(x,rx)+w(y,ry)+s.Rational(16,15)*(1-rz*rz)-2)
    Q=s.Poly(1-x-y-x*y-y*d,x,y)
    L=s.Poly(y-x,x,y)
    print("bidegrees",A.degree_list(), B.degree_list())
    stat=Counter()
    rec(*map(bern,[A,B,Q,L]),0,stat)
    print("PASSED",dict(stat))
