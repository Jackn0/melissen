"""Dyadic interval proof of the wall-face inequality in WEDGE_EDGE.md.
Only Python standard library and the current run's ../edge/interval.py are used.
"""
from pathlib import Path
from collections import Counter
from functools import lru_cache
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'edge'))
from interval import I,Jet,Q,zero,one,PI,const

@lru_cache(None)
def phi_zero():
    v=const(1,2)
    G=(1-v*v*v*v)*v.atan()/PI+v*v*v*v/2
    return (const(15,64)*(1+v*v)*v+const(1,32)-G)/(2*v*(1-v*v))

@lru_cache(200000)
def atanhc2_endpoint(q):
    # R(z)=atanh(sqrt(z))/sqrt(z), 0<=z<=1/4.
    # R and R' have nonnegative power series.
    if not 0<=q<=Q//4:raise ArithmeticError(('atanhc2 range',q/Q))
    v=I(q)
    h=zero;d=zero
    for i in range(28,-1,-1):
        d=h+d*v
        h=h*v+const(1,2*i+1).r
    return h+I(0,1),d+I(0,1)

def atanhc(x):
    z=x*x
    a,b=atanhc2_endpoint(z.r.l)
    c,d=atanhc2_endpoint(z.r.h)
    u=I(b.l,d.h)
    return Jet(I(a.l,c.h),u*z.x,u*z.y)

def expression(s,v,branch,rate):
    c=(1-s*s).sqrt()
    theta=(s/c).atan()
    alpha=((1+s*s)/4-s*theta/PI)/c
    t=const(1,4)+s/10
    b=v*v
    G=(1-b*b)*v.atan()/PI+b*b/2
    phi=phi_zero()-(b-const(1,4))/64 if rate==0 else const(1,100)
    x=1-s*v/c if branch==0 else b+s*v/c if branch==1 else 1+s*v/c
    diff=b-1 if branch==2 else 1-b
    k=2*x-1-b
    q=v/(c*x)
    ratio=q*atanhc(s*q)/atanhc(s)
    H=const(15,64)*v+c*(2*c*v+s*diff)*phi
    return 2*alpha*v*x-G+t*t/2*(1-ratio)-H*k

@lru_cache(200000)
def pt(s,v,branch,rate):
    return expression(Jet(I(s)),Jet(I(v)),branch,rate).r

def check(branch,rate):
    stat=Counter()
    def visit(a,b,l,r,depth):
        s=Jet(I(a,b),one)
        if branch<2:
            v0=((1-s)/(1+s)).sqrt().r
            if (branch==0 and l>v0.h) or (branch==1 and r<v0.l):
                stat['outside']+=1;return
        f=expression(s,Jet(I(l,r),zero,one),branch,rate)
        if f.r.l>=0:stat['direct']+=1;return
        if (branch==0 and r>=v0.l and f.y.h<=0) or (branch==1 and l<=v0.h and f.y.l>=0):
            y=I(min(l,v0.l),max(r,v0.h))
            g=expression(s,Jet(y,zero,one),branch,rate)
            if (branch==0 and g.y.h<=0) or (branch==1 and g.y.l>=0):
                stat['pure']+=1;return
        if a==0 and f.x.l>=0:
            if (l==Q//2 and rate==0 and branch!=1 and f.y.l>=0) or (r==Q and branch==2 and f.y.h<=0):
                stat['corner']+=1;return
        x=a if f.x.l>=0 else b if f.x.h<=0 else (a+b)//2
        y=l if f.y.l>=0 else r if f.y.h<=0 else (l+r)//2
        g=pt(x,y,branch,rate)+I(a-x,b-x)*f.x+I(l-y,r-y)*f.y
        if g.l>=0:stat['slope']+=1;return
        if depth>60:raise ArithmeticError((branch,rate,a/Q,b/Q,l/Q,r/Q,f.r,f.x,f.y))
        stat['split']+=1;stat['depth']=max(stat['depth'],depth+1)
        if b-a>=r-l:
            m=(a+b)//2
            visit(a,m,l,r,depth+1)
            visit(m,b,l,r,depth+1)
        else:
            m=(l+r)//2
            visit(a,b,l,m,depth+1)
            visit(a,b,m,r,depth+1)
    visit(0,(Q+4)//5,4*Q//5 if branch==1 else Q//2,Q,0)
    if sum(stat.values())!=2*stat['split']+1+stat['depth']:raise ArithmeticError(('cover',stat))
    print('branch',branch,'rate',rate,dict(stat),flush=True)
if __name__=='__main__':
    print('phi0',phi_zero().r,flush=True)
    for arg in (sys.argv[1:] or ['0','1','2']):
        for k in (0,1):check(int(arg),k)
