"""Independent verification of the quarter threshold in triangles.
Own dyadic arithmetic and arctangent, handwritten wall and triangle gradients.
For the global comparison, evaluate actual logarithmic lengths with series
remainder bounds on both sides and an independent 4-coordinate differential.
"""
from fractions import Fraction as F
from math import comb
from pathlib import Path
import subprocess
import tempfile
import sys
import flat_again as lib
from strip_again import Q,I,PI,atan,rational,sweep,ONE,ZERO,require

def check_positive(box):
    s,=box
    c=(1-s*s).sqrt()
    A=((1+s*s)/4-s*atan(s/c)/PI-2*s*s*lib.B)/c
    v=A-lib.K+c/(64*rational(146,100)**2)
    if v.l>0:return 'positive'

def bc(v):
    b=v*v
    K=lib.K
    f=K*(1+b)*v+rational(1,32)-(1-b*b)*atan(v)/PI-b*b/2-2*v*(K-rational(15,64))
    d=K*(1+3*b)-(1-b)/PI-4*v*b*(rational(1,2)-atan(v)/PI)-2*(K-rational(15,64))
    return f,d

def bc_check(box):
    v,=box
    f,d=bc(v)
    if f.l>=0:return 'direct'
    if v.h==Q and d.h<=0:return 'corner'
    m=lib.mid(v)
    if (bc(m)[0]+d*(v-m)).l>=0:return 'center'

def local():
    for K,B,cap,groups in [(254,14,420,[(2075,805,0),(2014,1000,19),(2075,1000,28)]),
                           (255,8,78,[(2140,835,0),(2140,1000,30)])]:
        lib.K=rational(K,1000)
        lib.B=rational(B,1000)
        s=I(0,-(-Q*cap//1000))
        sweep((s,),check_positive,'shift')
        for k in range(3):
            sweep((s,I(Q//2,Q)),lambda z:lib.wallcheck(z,k),f'wall {K} {k}')
        if K==255:sweep((I(Q//2,Q),),bc_check,'BC')
        for h,m,cost in groups:
            lib.WIDTH=rational(h,2000)
            lib.SECOND=rational(m,1000)
            lib.C=rational(1,32)+rational(cost,10000)
            sweep((I(Q//4,Q),)*2,lib.tricheck,f'height {h} cap {m} cost {cost}')

class D:
    __slots__=('v','g')
    def __init__(self,v,g=()):
        self.v=v
        self.g=g
    def lift(self,v,der):
        return D(v,tuple(der*u for u in self.g))
    def __neg__(self):return D(-self.v,tuple(-q for q in self.g))
    def __add__(self,b):
        if isinstance(b,D):
            return D(self.v+b.v,tuple(x+y for x,y in zip(self.g,b.g)))
        return D(self.v+b,self.g)
    __radd__=__add__
    def __sub__(self,b):return self+-b
    def __rsub__(self,b):return -self+b
    def __mul__(self,b):
        if isinstance(b,D):
            return D(self.v*b.v,tuple(self.v*y+b.v*x for x,y in zip(self.g,b.g)))
        return self.lift(self.v*b,b if isinstance(b,I) else I(b))
    __rmul__=__mul__
    def __truediv__(self,b):
        if isinstance(b,D):
            r=self.v/b.v
            return D(r,tuple((x-r*y)/b.v for x,y in zip(self.g,b.g)))
        return self.lift(self.v/b,ONE/b)
    def __rtruediv__(self,b):
        r=b/self.v
        return self.lift(r,-r/self.v)
    def sq(self):return self.lift(self.v**2,2*self.v)
    def root(self):
        if self.v.l<=0:raise ValueError("radical")
        r=self.v.sqrt()
        return self.lift(r,ONE/(2*r))
    def atan(self):return self.lift(atan(self.v),ONE/(1+self.v**2))

A=[rational((-1)**i*comb(2*i,i),4**i*(2*i+1)) for i in range(6)]
B=[rational((-1)**i,i+1) for i in range(6)]

def asinh_unit(x):
    # asinh(x)/x including its derivative. x^2 <= 0.212
    h=x.v
    require(h.l>=0 and h.h*100<47*Q,'asinh range')
    p=h*h
    t=I(0,Q)
    a=A[5]*t;d=a*10
    for i in range(4,0,-1):
        a=a*p+A[i];d=d*p+2*i*A[i]
    return x.lift(a*p+1,h*d)

def log_unit(x):
    # L(z)=integral 1/(1+zu), u in [0,1].
    z=x.v
    w=I(min(0,z.l),max(0,z.h))
    g=1+w
    a=B[5];d=5*a
    for i in range(4,0,-1):
        a=a*z+B[i];d=d*z+i*B[i]
    # derivative of z^6 int u^6/(1+zu) du
    return x.lift(a*z+1+z**6/(7*g),d+6*z**5/(7*g)-z**6/(8*g*g))

def due(h,x,ah):
    return x*log_unit(h*x)/(4*ah)

def term(h,k,b):
    c=(1+h.sq()).root()
    a=(h.sq()/2+rational(1,4))/c-h*h.atan()/PI
    s=h/c
    def call(x,y):
        return (a-k)*x*(1+h*x/2)+s*b*(y.sq()-(1+h*x).sq())
    return call

def outer(h,k,r):
    return (h*k-h.atan()/PI)*(1-r.sq())

def calc(box,side,special,cost,deriv):
    def var(x,i):
        return D(x,tuple(ONE if i==j else ZERO for j in range(4)) if deriv else ())
    w,d,z,g=[var(x,i) for i,x in enumerate(box)]
    den=1-w*d
    e=(w+d)/den
    H=2/den
    if deriv and (w.v.l>d.v.h or (d*e).v.l>Q or
                  (z-H/2+rational(1,4)-1/(32*H)).v.l>0):
        return None
    ytop=e*(1-z)
    err=rational(cost if special else 0,10000)
    aw=asinh_unit(w)
    if side:
        ad=asinh_unit(d)
        k=rational(254,1000);b=rational(14,1000)
        x=g*side
        Y=H-(H-1)*z
        xc=(d-w)*(1-z)/den
        y1=1-g*(w if side<0 else d)
        y2=(Y-z+(x-xc).sq()/(Y+z))/2
        adjacent=1-g*(d if side<0 else w)
        if deriv:
            for bound in (y1,y2):
                if bound.v.h<(rational(805,1000).l if special else Q//4):return None
                if (g.sq()-bound*adjacent).v.l>0:return None
        phase=(w*aw+d*ad)/2
        length=due(w,x,aw)+due(w,ytop,aw)+due(d,-x,ad)+due(d,ytop,ad)
        f=term(w,k,b);j=term(d,k,b)
        base=outer(e,k,z)+f(ytop,z)+j(ytop,z)+(phase-length)/16+err
        return [phase-length-rational(1,2)],[base+f(x,y)+j(-x,y) for y in (y1,y2)]
    k=rational(255,1000);b=rational(8,1000)
    cot=1/d
    x=cot*(1-g)
    if deriv and ((x+ytop).sq()-4*g*z).v.h<0:return None
    f=term(w,k,b)
    length=due(w,x,aw)+due(w,ytop,aw)
    base=(outer(e,k,z)+outer(cot,k,g)+err+f(x,g)+f(ytop,z)
          +(x+ytop)*(rational(15,64)-k)+(w*aw/2-length)/16)
    qB=1/((1+d.sq()).root()+d).sq()
    return [],[base,base+rational(1,16)-qB.sq()]

def shape(box,side,special,cost):
    r=calc(box,side,special,cost,True)
    if r is None:return 'outside'
    first,last=r
    if (not first or first[0].v.h<=0) and min(q.v.h for q in last)<=0:return 'range'
    m=tuple(lib.mid(x) for x in box)
    a,b=calc(m,side,special,cost,False)
    diff=[x-y for x,y in zip(box,m)]
    def check(f,g):
        if f.v.h<=0:return True
        return (g.v+sum((h*j for h,j in zip(f.g,diff)),ZERO)).h<=0
    if (not first or check(first[0],a[0])) and any(check(v,u) for v,u in zip(last,b)):
        return 'slope'

def span(a,b):
    return I(Q*a//10000,-(-Q*b//10000))

def shapes():
    ds=[400,800,1400,1750,2340,3540,4600,7500,10000]
    ws=[800,1400,1160,1000,870,772,772,694]
    ks=[5,5,6,7,8,9,9,10]
    for i,(lo,hi,u0,k) in enumerate(zip(ds,ds[1:],ws,ks)):
        a,b,h=(rational(j,10000) for j in (lo,hi,u0))
        q=lambda x:1/((1+x*x).sqrt()+x)**2
        if i>0:require((q(h)**k).h<Q//4,'w bound')
        if 2<=i<7:require((q(a)**(11-k)).h<Q//4,'B count')
        if i==7:
            require((q(a)-rational(1,4)).l<=0<=(q(a)-rational(1,4)).h,'B threshold')
            product=h*((1+h*h).sqrt()-h)
        else:product=b*h
        H=2/(1-product)
        cap=[2014,2075,2140][0 if i==0 else 1 if i<6 else 2]
        require(H.h*1000<cap*Q,'height')
        require((H/2-rational(1,4)+rational(1,32)/H).h<(rational(805 if i<6 else 835,1000)).l,'max radius')
        require(((h if i>=6 else b)/(1+(h if i>=6 else b)**2).sqrt()).h*1000<(78 if i>=6 else 420)*Q,'sine cap')
        for side in ([-1,1] if i<6 else [0]):
            for special in [False,True]:
                cost=19 if i==0 else 28 if i<6 else 30
                box=(span(0,u0),span(lo,hi),span(2500,6500 if special else (8050 if side else 8350)),
                     span(0 if side else 2500,10000))
                sweep(box,lambda z:shape(z,side,special,cost),f'd[{lo},{hi}] side={side} special={special}')

def replay():
    root=Path(__file__).resolve().parents[1]/'endcap'
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'check'
        subprocess.run(['c++','-O3','-std=c++17','-fsanitize=undefined','-fno-sanitize-recover=undefined',
                        root/'compare.cpp','-o',exe],check=True,timeout=45)
        out=subprocess.run([exe],capture_output=True,timeout=60,check=True).stdout
        require(out==(root/'comparison.log').read_bytes(),'replay mismatch')
        out=subprocess.run([sys.executable,'-B',root/'local_verify.py'],capture_output=True,timeout=60,check=True).stdout
        require(out==(root/'local.log').read_bytes(),'local replay mismatch')
    print('PASS original logs replay',flush=True)
if __name__=='__main__':
    if len(sys.argv)==1 or 'local' in sys.argv:local()
    if len(sys.argv)==1 or 'shapes' in sys.argv:shapes()
    if len(sys.argv)==1 or 'replay' in sys.argv:replay()
