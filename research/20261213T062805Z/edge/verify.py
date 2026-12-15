"""Exact inequalities for the strip. Only Python integers and standard library."""
from interval import I,Jet,Q,zero,one,PI,const
from collections import Counter
from functools import lru_cache

lo=Q//4
t=const(1,4)
K=const(15,64)
N=const(1,32)
def W0(b):
    r=b.sqrt()
    return K*(1+b)*r+N-((1-b*b)*r.atan()/PI+b*b/2)
phi0=W0(t)/(2*t.sqrt()*(1-t))

def rates(v):
    return (phi0-(v-t)/64,const(1,100))

def wall(u,k):
    return W0(u)-2*u.sqrt()*(1-u)*rates(u)[k]
def triangle(u,v,k):
    s=1+u+v
    A=(s*u*v).sqrt()
    z=A/s
    G=(z.atan()+u*u*(z/u).atan()+v*v*(z/v).atan())/PI
    a=s.sqrt()+v.sqrt()
    q=1 if k==0 else u*a*a/((1+u)*(1+u))
    b=rates(v)[1 if v.r.l*10>3*Q else 0]
    return (K+2*b)*A-G+N*q*q-(1+u)*(2*q-1-u)/1000

def check_wall(k):
    st=Counter()
    def node(a,b,d):
        f=wall(Jet(I(a,b),one),k)
        if f.r.l>=0:st['value']+=1;return
        if f.x.l>=0 and ((a==lo and k==0) or wall(Jet(I(a)),k).r.l>=0):
            st['positive']+=1;return
        if f.x.h<=0 and (b==Q or wall(Jet(I(b)),k).r.l>=0):
            st['negative']+=1;return
        if d>40:raise ArithmeticError((a/Q,b/Q,k,f.r,f.x))
        m=(a+b)//2
        st['split']+=1
        node(a,m,d+1)
        node(m,b,d+1)
    node(lo,Q,0)
    print("wall",k,dict(st),flush=True)

def check_tri():
    st=Counter()
    @lru_cache(100000)
    def point(a,b,k,var):
        # var=0 or 1 selects which lower bound on phi to use
        u=Jet(I(a));v=Jet(I(b))
        s=1+u+v
        A=(s*u*v).sqrt()
        z=A/s
        G=(z.atan()+u*u*(z/u).atan()+v*v*(z/v).atan())/PI
        x=s.sqrt()+v.sqrt()
        q=1 if k==0 else u*x*x/((1+u)*(1+u))
        return ((K+2*rates(v)[var])*A-G+N*q*q-(1+u)*(2*q-1-u)/1000).r
    def node(a,b,c,d,depth):
        if b<c:st['exterior']+=1;return
        for k in (1,0):
            f=triangle(Jet(I(a,b),one),Jet(I(c,d),zero,one),k)
            if f.r.l>=0:st['value'+str(k)]+=1;return
            var=int(c*10>3*Q)
            if f.x.h<=0 and f.y.l>=0 and b==Q and c==lo and var==0:
                st['corner'+str(k)]+=1;return
            # Mean-value bound. Use a minimizing endpoint for each known derivative sign.
            x=a if f.x.l>=0 else b if f.x.h<=0 else (a+b)//2
            y=c if f.y.l>=0 else d if f.y.h<=0 else (c+d)//2
            g=point(x,y,k,var)+I(a-x,b-x)*f.x+I(c-y,d-y)*f.y
            if g.l>=0:st['slope'+str(k)]+=1;return
        if depth>56:raise ArithmeticError((a/Q,b/Q,c/Q,d/Q,f.r,f.x,f.y))
        st['split']+=1
        st['depth']=max(st['depth'],depth+1)
        if b-a>=d-c:
            m=(a+b)//2
            node(a,m,c,d,depth+1);node(m,b,c,d,depth+1)
        else:
            m=(c+d)//2
            node(a,b,c,m,depth+1);node(a,b,m,d,depth+1)
    node(lo,Q,lo,Q,0)
    if sum(st.values())!=1+2*st['split']+st['depth']:raise ArithmeticError('tree')
    print("triangle",dict(st),flush=True)
if __name__=='__main__':
    print("pi",PI.r,"phi_0",phi0.r,flush=True)
    if not (phi0.r.l*100>Q and phi0.r.h*1000<11*Q):raise ArithmeticError('constants')
    check_wall(0)
    check_wall(1)
    check_tri()

