"""Exact bounds for the integrated 48-piece spline, including the supporting convex reward."""
from pathlib import Path
from fractions import Fraction as Q
from functools import lru_cache
import sys
src=Path(__file__).resolve().parents[1]/'search'
sys.path.insert(0,str(src))
from dg_verify import add,mul,deriv,subs,value,scale,positive,check
s=Q(163,125);a=2-s;v=2*s-2
L=Q(14,5);M=Q(21,2);c=Q(245,1000)
@lru_cache(None)
def exp_lower(z):
    m=1<<80;lo,hi=0,m+1
    r=m**v.denominator*z.numerator**v.numerator;d=z.denominator**v.numerator
    while hi-lo>1:
        g=(hi+lo)//2
        if g**v.denominator*d<=r:lo=g
        else:hi=g
    return Q(lo,m),Q(hi,m)
def br(p,x):
    k=value(p,x)
    return sorted(k*y for y in exp_lower(x))
def main():
    h,d,*_=([Q(int(x),10**9) for x in line.split()] for line in open(src/'dg_5337_48_4.dat'))
    n=48
    check(len(h)==len(d)==n+1)
    lo=hi=0
    pieces=[]
    signs=0
    for i in range(n):
        f=[h[i],d[i],3*(h[i+1]-h[i])-2*d[i]-d[i+1],2*(h[i]-h[i+1])+d[i]+d[i+1]]
        for p in [add([5],scale(deriv(f),n)),add([5],scale(deriv(f),-n)),add([Q(149,100)],f,-1)]:
            signs+=positive(p)
        r,u=Q(i,n),Q(i+1,n)
        P=subs(f,-i,n)
        B=[k*2*a/(v+j) for j,k in enumerate(P)]
        l0,l1=br(B,r);h0,h1=br(B,u)
        pieces.append((P,B,lo-l1,hi-l0))
        lo+=h0-l1;hi+=h1-l0
    check(lo>1 and hi<Q(1001,1000))
    print('spline signs',signs,'J floor 1e12',int(lo*10**12))
    @lru_cache(None)
    def G(z):
        i=min(n-1,int(n*z));P,B,l,h=pieces[i]
        if not z:
            return value(P,0),B[0]/hi,B[0]/lo
        left,right=br(B,z);ll,uu=exp_lower(z)
        check(l+left>0)
        return value(P,z),(l+left)/(hi*uu),(h+right)/(lo*ll)
    def verify(r,u,depth):
        z=(r+u)/2
        P,gl,gu=G(z)
        # Both P and H(p)/p (as a function of z) are 5-Lipschitz.
        e=(u-r)*Q(5,2)
        if gl-e>=Q(94,100) and gu+e<=L*(P-e)+M*r*r:return 1
        check(depth<25)
        return verify(r,z,depth+1)+verify(z,u,depth+1)
    print('integral support boxes',verify(Q(0),Q(1),0))
    pi=Q(314159,100000)
    t=Q(4,25);k=c*pi;v0=a/(s-1)
    check((2*a/(v+1))<1 and s*Q(94,100)>a*Q(149,100) and a*(Q(149,100)+Q(5,2))<2*L)
    check(t**s.numerator*4**s.denominator<(Q(1,2)**s.numerator))
    bound=((1+L)*Q(132,1000)+M*t*t)/(1+k*v0*Q(1000,1001))
    check(bound**a.denominator<t**a.numerator)
    check((L-v0)*k*t>Q(16,1000)*(1+L))
    print('constants passed')
if __name__=='__main__':
    main()
