"""Exploration only. Superseded by corner.cpp. Some pre-certificate wall angles used a tangency assumption that fails for neighboring walls."""
from model import *
def strip_walls(u,v,a=1,b=1):
    L=(u+v+1)/(u*v)
    V=[L,u,(v+1)/u,(u+1)/v,v]
    h=[V[(i+3)%5]*a**((-1)**i)*b**((-1)**((i-1)%5))-1 for i in range(5)]
    if min(h)<=0 or max(h)>1:return
    t=[1/x for x in h]
    d=(L-h[0]-h[4])/(h[0]*h[4])
    if not 0<=d<=1:return
    A=[(0,0,1,4)]
    for k,x in zip((1,u,v,1),(0,2/u,2*(L-1/v),2*L)):
        A.append((k*k,k*k*x,1,k*k*x*x))
    E=[(t[0]**2,2*t[0],2*t[0]**2-1,4*t[0]**2)]
    for i in range(1,4):
        l,r=((1,u),(u,v),(v,1))[i-1]
        x=A[i][1]/A[i][0]
        k=(l*l+r*r)*t[i]**2-2*t[i]*l*r
        m=k*x+2*t[i]*(t[i]*r/l-1)
        E.append((k,m,2*t[i]**2-1,2*x*m-k*x*x+4/l**2*t[i]**2))
    E.append((t[4]**2,2*L*t[4]**2-2*t[4],2*t[4]**2-1,4*L*L*t[4]**2-8*L*t[4]+4*t[4]**2))
    return A,E,t,d,L

def corners(A,E,t,d,L):
    x,y,r=unpack(E[0]);X,Y,R=unpack(E[4])
    D=hypot(X-x,Y-y)
    f=(r*r+D*D-R*R)/(2*D)
    H=sqrt(max(0,r*r-f*f))
    for e in [-1,1]:
        p=x+(f*(X-x)+e*H*(y-Y))/D
        q=y+(f*(Y-y)+e*H*(X-x))/D
        k=[bend(c,p,q) for c in A];b=[bend(c,p,q) for c in E]
        yield e,p,q,k,b

def examples(n):
    best=10;count=0
    for i in range(n):
        u=random.uniform(1.4,1.84)
        v=random.uniform(u,1.93)
        a=1+random.random()*.23
        W=strip_walls(u,v,a)
        if not W:continue
        A,E,t,d,L=W
        for e,p,q,k,b in corners(*W):
            err=max(-min(k),-min(b),max(k)-1,max(b)-1,
               max(1-ID(E[i-1],E[(i+1)%5]) for i in range(5)))
            if err<best:best=err;print(i,err,u,v,a,e,p,q,k,b,d,flush=True)
            if err<1.e-9:count+=1
    print(n,count,best)
if __name__=="__main__":
    signal.alarm(120)
    examples(int(sys.argv[1]))
