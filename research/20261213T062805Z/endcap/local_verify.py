"""Dyadic interval proof of the local inequalities in QUARTER.md.
Only Python standard library and the current run's ../edge/interval.py are used.
"""
from pathlib import Path
from collections import Counter
from functools import lru_cache
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'edge'))
from interval import I,Jet,Q,zero,one,PI,const

K=const(254,1000)
t=const(1,4)
C=const(14,1000)

def expression(s,v,branch):
    c=(1-s*s).sqrt()
    theta=(s/c).atan()
    alpha=((1+s*s)/4-s*theta/PI)/c
    b=v*v
    G=(1-b*b)*v.atan()/PI+b*b/2
    x=1-s*v/c if branch==0 else b+s*v/c if branch==1 else 1+s*v/c
    diff=b-1 if branch==2 else 1-b
    k=2*x-1-b
    q=v/(c*x)
    ratio=q
    H=K*v
    return 2*alpha*v*x-G+t*t/2*(1-ratio)-H*k+s*C*(diff*(1+b)-4*s*v*x/c)

@lru_cache(200000)
def pt(s,v,branch):
    return expression(Jet(I(s)),Jet(I(v)),branch).r

def check(branch):
    stat=Counter()
    def visit(a,b,l,r,depth):
        s=Jet(I(a,b),one)
        if branch<2:
            v0=((1-s)/(1+s)).sqrt().r
            if (branch==0 and l>v0.h) or (branch==1 and r<v0.l):
                stat['outside']+=1;return
        f=expression(s,Jet(I(l,r),zero,one),branch)
        if f.r.l>=0:stat['direct']+=1;return
        if (branch==0 and r>=v0.l and f.y.h<=0) or (branch==1 and l<=v0.h and f.y.l>=0):
            y=I(min(l,v0.l),max(r,v0.h))
            g=expression(s,Jet(y,zero,one),branch)
            if (branch==0 and g.y.h<=0) or (branch==1 and g.y.l>=0):
                stat['pure']+=1;return
        if (a==0 and f.x.l>=0 and r==Q and branch==2 and f.y.h<=0):
            stat['corner']+=1;return
        x=a if f.x.l>=0 else b if f.x.h<=0 else (a+b)//2
        y=l if f.y.l>=0 else r if f.y.h<=0 else (l+r)//2
        g=pt(x,y,branch)+I(a-x,b-x)*f.x+I(l-y,r-y)*f.y
        if g.l>=0:stat['slope']+=1;return
        if depth>60:raise ArithmeticError((branch,a/Q,b/Q,l/Q,r/Q,f.r,f.x,f.y))
        stat['split']+=1;stat['depth']=max(stat['depth'],depth+1)
        if b-a>=r-l:
            m=(a+b)//2
            visit(a,m,l,r,depth+1)
            visit(m,b,l,r,depth+1)
        else:
            m=(l+r)//2
            visit(a,b,l,m,depth+1)
            visit(a,b,m,r,depth+1)
    visit(0,smax,Q//2,Q,0)
    if sum(stat.values())!=2*stat['split']+1+stat['depth']:raise ArithmeticError(('cover',stat))
    print('branch',branch,dict(stat),flush=True)
def tri(u,v,code):
    S=1+u+v
    area=(S*u*v).sqrt()
    h=area/S
    G=(h.atan()+u*u*(h/u).atan()+v*v*(h/v).atan())/PI
    if code==0:q=const(1)
    if code==1:q=u/cap
    if code==2:
        a=S.sqrt()+v.sqrt()
        q=u*a*a/((1+u)*(1+u)*Hhalf)
    return K*area-G+penalty*q*q

@lru_cache(50000)
def tri_pt(u,v,code):
    return tri(Jet(I(u)),Jet(I(v)),code).r

def check_tri():
    stat=Counter()
    def visit(a,b,c,d,depth):
        if b<c:stat['outside']+=1;return
        for code in range(3):
            f=tri(Jet(I(a,b),one),Jet(I(c,d),zero,one),code)
            if f.r.l>=0:stat[f'direct-{code}']+=1;return
            x=a if f.x.l>=0 else b if f.x.h<=0 else (a+b)//2
            y=c if f.y.l>=0 else d if f.y.h<=0 else (c+d)//2
            g=tri_pt(x,y,code)+I(a-x,b-x)*f.x+I(c-y,d-y)*f.y
            if g.l>=0:stat[f'slope-{code}']+=1;return
        if depth>50:raise ArithmeticError((a/Q,b/Q,c/Q,d/Q,f.r))
        stat['split']+=1;stat['depth']=max(stat['depth'],depth+1)
        if b-a>=d-c:
            m=(a+b)//2
            visit(a,m,c,d,depth+1)
            visit(m,b,c,d,depth+1)
        else:
            m=(c+d)//2
            visit(a,b,c,m,depth+1)
            visit(a,b,m,d,depth+1)
    visit(Q//4,Q,Q//4,Q,0)
    if sum(stat.values())!=2*stat['split']+1+stat['depth']:raise ArithmeticError(('cover',stat))
    print('triangle',dict(stat),flush=True)


def easy(a,b,fun,depth=0):
    f=fun(Jet(I(a,b),one))
    if f.r.l>=0:return 1
    if b==Q and f.x.h<=0 and fun==BC:return 1
    if depth>45:raise ArithmeticError((a/Q,b/Q,f.r))
    m=(a+b)//2
    return easy(a,m,fun,depth+1)+easy(m,b,fun,depth+1)
def none_at_zero(s):
    c=(1-s*s).sqrt()
    return ((1+s*s)/4-s*(s/c).atan()/PI)/c-2*s*s*C/c-K+c/(64*const(146,100)*const(146,100))
def BC(v):
    b=v*v
    return K*(1+b)*v+const(1,32)-((1-b*b)*v.atan()/PI+b*b/2)-2*v*(K-const(15,64))
if __name__=="__main__":
    for ka,co,smaxi,triangles in [
       (254,14,420,[(2075,805,0),(2014,1000,19),(2075,1000,28)]),
       (255,8,78,[(2140,835,0),(2140,1000,30)])]:
        print('start',ka,co,smaxi)
        K=const(ka,1000); C=const(co,1000)
        smax=(Q*smaxi+999)//1000
        pt.cache_clear()
        print('shift',easy(0,smax,none_at_zero))
        if ka==255:print('BC',easy(Q//2,Q,BC))
        for branch in range(3):check(branch)
        for h,v,cost in triangles:
            print('triangle',h,v,cost)
            Hhalf=const(h,2000);cap=const(v,1000);penalty=const(1,32)+const(cost,10000)
            tri_pt.cache_clear()
            check_tri()
