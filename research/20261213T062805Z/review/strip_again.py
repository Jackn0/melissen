"""Independent verification of STRIP_QUARTER.md via handwritten derivatives.

The interval class and positive-series arctangent bounds are reused from
other independent calculations, with no import from edge/.
"""
from collections import Counter
from functools import lru_cache
from four_again import Q,I
from tail import check as angles


def require(ok,reason):
    if not ok:raise ArithmeticError(reason)


def rational(a,b=1):
    return I(a*Q//b,-((-a*Q)//b))


scale=Q//angles.Q
PI=I(2*scale*angles.HALF_CLOSE,2*scale*angles.HALF_FAR)


@lru_cache(maxsize=100000)
def raw(n):
    require(n>=0,"negative argument")
    if n>Q:
        return PI/2-atan(1/I(n,n))
    lo=n//scale
    hi=-((-n)//scale)
    return I(scale*angles.atan_lower(lo),scale*angles.atan_upper(hi))


def atan(x):
    return I(raw(x.l).l,raw(x.h).h)


T=rational(1,4)
K=rational(15,64)
H=rational(1,32)
ZERO=I(0)
ONE=I(1)


def W(v):
    r=v.sqrt()
    p=atan(r)/PI
    return K*(1+v)*r+H-(1-v*v)*p-v*v/2


PHI0=W(T)*rational(4,3)


def branch(v,linear):
    return (PHI0-(v-T)/64,rational(-1,64)) if linear else (rational(1,100),ZERO)


def wall(v,linear):
    b,bp=branch(v,linear)
    r=v.sqrt()
    F=W(v)-2*r*(1-v)*b
    fx=(K*(1+3*v)-(1-v)/PI)/(2*r)+2*v*atan(r)/PI-v
    fx=fx-(1-3*v)*b/r-2*r*(1-v)*bp
    return F,fx


def triangle(u,v,linear,active):
    b,bp=branch(v,linear)
    S=1+u+v
    A=(u*v*S).sqrt()
    h=A/S
    alpha,beta,gamma=atan(h),atan(h/u),atan(h/v)
    G=(alpha+u*u*beta+v*v*gamma)/PI
    J=1/(1+h*h)+u/(1+(h/u)**2)+v/(1+(h/v)**2)
    Gu=(2*u*beta-h/(1+(h/u)**2)+h*(1/u-1/S)*J/2)/PI
    Gv=(2*v*gamma-h/(1+(h/v)**2)+h*(1/v-1/S)*J/2)/PI
    if active:
        rad=S.sqrt()+v.sqrt()
        q=u*(rad/(1+u))**2
        qu=q*(1/u-2/(1+u)+1/(S.sqrt()*rad))
        qv=q/(S*v).sqrt()
    else:
        q,qu,qv=ONE,ZERO,ZERO
    C=(K+2*b)*A
    F=C-G+q*q/32-(1+u)*(2*q-1-u)/1000
    dq=q/16-(1+u)/500
    fu=C*(1/S+1/u)/2-Gu+dq*qu-(q-1-u)/500
    fv=C*(1/S+1/v)/2+2*bp*A-Gv+dq*qv
    return F,fu,fv


def split(box):
    i=max(range(len(box)),key=lambda j:box[j].h-box[j].l)
    a,b=box[i].l,box[i].h
    m=(a+b)//2
    require(a<m<b,"too narrow")
    return [box[:i]+(I(l,r),)+box[i+1:] for l,r in ((a,m),(m,b))]


def wall_check(box,linear):
    v,=box
    F,fx=wall(v,linear)
    if F.l>=0:return "value"
    if fx.l>=0:
        if v.l==T.l and linear:return "left equality"
        if wall(I(v.l,v.l),linear)[0].l>=0:return "left"
    if fx.h<=0:
        if v.h==Q:return "right equality"
        if wall(I(v.h,v.h),linear)[0].l>=0:return "right"
    z=(v.l+v.h)//2
    mid=I(z,z)
    g=wall(mid,linear)[0]+fx*(v-mid)
    if g.l>=0:return "center"


def tri_check(box):
    u,v=box
    if u.h<v.l:return "outside"
    linear=v.l*100<=29*Q
    for active in (False,True):
        F,fu,fv=triangle(u,v,linear,active)
        if F.l>=0:return "value"
        if linear and u.h==Q and v.l==T.l and fu.h<=0 and fv.l>=0:
            return "exact corner"
        z,w=(u.l+u.h)//2,(v.l+v.h)//2
        x,y=I(z,z),I(w,w)
        g=triangle(x,y,linear,active)[0]+(u-x)*fu+(v-y)*fv
        if g.l>=0:return "center Q" if active else "center 1"


def sweep(box,func,label):
    pending=[(box,0)]
    kinds=Counter()
    depth=0
    while pending:
        box,h=pending.pop()
        depth=max(depth,h)
        ok=func(box)
        if ok:
            kinds[ok]+=1
            continue
        require(h<60,"unverified box")
        pending.extend((child,h+1) for child in split(box))
        kinds["split"]+=1
    require(sum(kinds.values())==2*kinds["split"]+1,"cover")
    print("PASS",label,dict(kinds),"depth",depth,flush=True)


if __name__=="__main__":
    require(PHI0.l*100>Q and PHI0.h*1000<11*Q,"edge constant")
    print("PASS phi0 interval",PHI0.l,PHI0.h,"over",Q,flush=True)
    initial=(I(T.l,Q),)
    for mode in (True,False):
        sweep(initial,lambda b:wall_check(b,mode),f"wall linear={mode}")
    sweep(initial*2,tri_check,"triangles")
