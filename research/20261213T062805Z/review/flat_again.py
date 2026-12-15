"""FLAT_EDGE critical inequalities using a separate interval library and explicit derivatives."""
from strip_again import I,Q,PI,atan,rational,require,sweep,ONE,ZERO
from fractions import Fraction as F
K=rational(253,1000)
B=rational(28,1000)
C=rational(61,2000)
FIRST=ONE
SECOND=rational(77,100)
WIDTH=rational(1002,1000)

def mid(i):
    m=(i.l+i.h)//2
    return I(m,m)

def triangle(u,v,k):
    S=1+u+v
    area=(S*u*v).sqrt()
    h=area/S
    t0,tu,tv=atan(h),atan(h/u),atan(h/v)
    G=(t0+u*u*tu+v*v*tv)/PI
    if k==0:q,qu,qv=1/FIRST,ZERO,ZERO
    if k==1:q,qu,qv=u/SECOND,1/SECOND,ZERO
    if k==2:
        x=S.sqrt()+v.sqrt()
        q=u*(x/(1+u))**2/WIDTH
        qu=q*(1/u-2/(1+u)+1/(S.sqrt()*x))
        qv=q/(S*v).sqrt()
    val=K*area-G+C*q*q
    H=(K-1/PI)*area/2
    du=H*(1/u+1/S)+2*(h-u*tu)/PI+2*C*q*qu
    dv=H*(1/v+1/S)+2*(h-v*tv)/PI+2*C*q*qv
    return val,du,dv

def wall(s,v,k):
    sig=-1 if k==0 else 1
    d=int(k==1)
    e=-1 if k==2 else 1
    c=(1-s*s).sqrt()
    theta=atan(s/c)
    x=1-d+d*v*v+sig*s*v/c
    xs=sig*v/(c**3)
    xv=2*d*v+sig*s/c
    psi=atan(v)/PI
    A=((1+s*s)/4-s*theta/PI-2*s*s*B)/c-K
    As=(s/2-4*s*B-theta/PI-s/(PI*c))/c+(A+K)*s/(c*c)
    G=(1-v**4)*psi+(v**4)/2
    Gv=(1-v*v)/PI+4*(v**3)*(rational(1,2)-psi)
    val=2*A*v*x+K*v*(1+v*v)+(1-v/(c*x))/32-G+e*s*B*(1-v**4)
    ds=2*v*(As*x+A*xs)+v/(c*x)*(xs/x-s/(c*c))/32+e*B*(1-v**4)
    dv=2*A*(x+v*xv)+K*(1+3*v*v)-Gv+(v*xv-x)/(32*c*x*x)-4*e*s*B*(v**3)
    return val,ds,dv

def wallcheck(box,k):
    s,v=box
    if k<2:
        v0=((1-s)/(1+s)).sqrt()
        if k==0 and v.l>v0.h:return 'outside'
        if k==1 and v.h<v0.l:return 'outside'
        w=I(min(v.l,v0.l),max(v.h,v0.h))
        dw=wall(s,w,k)[2]
        if k==0 and dw.h<=0 or k==1 and dw.l>=0:return 'equality'
    value,ds,dv=wall(s,v,k)
    if value.l>=0:return 'direct'
    if k==2 and s.l==0 and v.h==Q and ds.l>=0 and dv.h<=0:return 'corner'
    a,b=mid(s),mid(v)
    if (wall(a,b,k)[0]+(s-a)*ds+(v-b)*dv).l>=0:return 'center'

def tricheck(box):
    u,v=box
    if u.h<v.l:return 'outside'
    for k in range(3):
        val,du,dv=triangle(u,v,k)
        if val.l>=0:return f'direct-{k}'
        x,y=mid(u),mid(v)
        if (triangle(x,y,k)[0]+du*(u-x)+dv*(v-y)).l>=0:return f'center-{k}'

def constants():
    s,w,c,e=F(1,25),F(41,1000),F(999,1000),F(83,1000)
    a=F(77,100);p=F(1,4);b=F(28,1000);k=F(253,1000)
    pi=F(22,7)
    assert c*c < 1-s*s and s/c<w
    assert 1/(1-w*w)<F(1002,1000) and 2*w/(1-w*w)<e
    assert F(1,4)-k+c/(64*F('1.05')**2)-2*s*s*b/c>0
    assert 1/(2*(1-2*w/3))<F('.515') and F('.515')*w<F('.022')
    assert F('1.002')-p+p*p/4<a
    assert -c/4+F('2.004')*s<F('-.16')
    assert (1-e*e/3)/pi>F('.317') and (1-w*w)*c>F('.997')
    assert k-F('.317')-F('.997')*b<-F('.091')
    assert F(1,4)+1/(4*(1+c))-1/pi<F('.06') and F('.06')*w<F('.0025')
    assert F(1,24)/(1-w*w/6)<F('.042')
    assert (F(1,4)+F('.042')*w*w)/(2*(1-w))<F('.131')
    assert (1-w*w)*(1-w*e/2)/2>F('.498')
    assert F('.498')*(1-a)-F('.042')*w-F('.131')>-F('.020')
    assert -F('.091')*(1-a*a)+F('.0025')+F('.535')/16<0
    assert F('.535')*e<F(1,2)
    assert 2+2*e*F('.75')<F('2.125')<2*F('.958')+F('.5')
    assert F('.958')**2<F('.918') and F('.958')-F('.75')*e>F('.89')
    assert 1-F('1.11')*w>F('.95')
    assert F('.974')**2<F('.95') and F('.75')/(2*F('.974'))<F('.39')
    assert (F('.5')+F('.39')*e)**2<F('.284')<F('.533')**2
    assert 2*F('.533')*F('.026')<F('.028')
    assert F('.93')*(1-w*w)>F('.928') and F('1.02')*w<F('.042')
    assert (F('.5')+F('.274')*e)**4<F(1,16)+F('.148')*e
    assert (1-F('.506')*F('.042'))**2<1-F('.042')
    assert 1-F('1.02')/4-F('.042')/2>=F('.724') and F('.218')*F('.928')>F('.202')
    assert F('.084')*w+(F('.5')+F('.084')*w*w)*F('1.02')/(2*(1-F('.042')))<F('.28')
    assert F('.148')-F('.202')+F('.515')*F('.284')**2<0
    print('PASS scalar bounds',flush=True)

if __name__=='__main__':
    constants()
    for k in range(3):
        sweep((I(0,-(-Q//25)),I(Q//2,Q)),lambda z:wallcheck(z,k),f'wall {k}')
    sweep((I(Q//4,Q),)*2,tricheck,'three disks')
