"""Dyadic interval proof of the wall-face inequality in FLAT_EDGE.md.
Only Python standard library and the current run's ../edge/interval.py are used.
"""
from pathlib import Path
from collections import Counter
from functools import lru_cache
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'edge'))
from interval import I,Jet,Q,zero,one,PI,const

K=const(15,64)+const(1,50)
t=const(257,1000)
C=const(3,100)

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
    visit(0,(Q+24)//25,4*Q//5 if branch==1 else Q//2,Q,0)
    if sum(stat.values())!=2*stat['split']+1+stat['depth']:raise ArithmeticError(('cover',stat))
    print('branch',branch,dict(stat),flush=True)
if __name__=='__main__':
    for k in range(3):check(k)
