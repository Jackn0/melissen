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

def corner_half():
    # At v=1/2 and branch 0 or 2 the residual is u^2 times a smooth
    # factor. Here u is respectively s or -s and theta/s <= 1/c.
    h=(Q+4)//5
    u=Jet(I(-h,h))
    c=Jet(I((one-I(0,h)*I(0,h)).sqrt().l,Q))
    x=1-u/(2*c)
    P=phi_zero()
    H=const(15,128)+P
    C=(1-28*P)/60
    L=(const(1,4)+1/(4*(1+c))-1/(PI*c))/c
    J=L*x+u*((H-const(1,8))/(c*(1+c))+const(9,16)*P/(1+c)-P/c)
    J=J+const(3,2)*P-2*C*x/c-((1+u/2)/(1+c)+const(1,4))/(32*(2*c-u))
    if J.r.l<=0:raise ArithmeticError(('corner',J.r))
    print('v=1/2 factored lower estimate',J.r,flush=True)

def expression(s,v,branch,rate):
    c=(1-s*s).sqrt()
    theta=(s/c).atan()
    alpha=((1+s*s)/4-s*theta/PI)/c
    t=const(1,4)
    b=v*v
    G=(1-b*b)*v.atan()/PI+b*b/2
    phi=phi_zero()-(b-const(1,4))/64 if rate==0 else const(1,100)
    x=1-s*v/c if branch==0 else b+s*v/c if branch==1 else 1+s*v/c
    diff=b-1 if branch==2 else 1-b
    k=2*x-1-b
    q=v/(c*x)
    ratio=q
    H=const(15,64)*v+c*(2*c*v+s*diff)*phi
    C=(1-28*phi_zero())/60
    return 2*alpha*v*x-G+t*t/2*(1-ratio)-H*k+s*C*(diff*(1+b)-4*s*v*x/c)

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
        if (l==Q//2 and rate==0 and branch!=1 and f.y.l>=0) or (a==0 and f.x.l>=0 and r==Q and branch==2 and f.y.h<=0):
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
    corner_half()
    for arg in (sys.argv[1:] or ['0','1','2']):
        for k in (0,1):check(int(arg),k)
