from enclose import *

def params(u,v):
    L=(u+v+1)/(u*v)
    V=[L,u,(v+1)/u,(u+1)/v,v]
    t=[1/(V[(i+3)%5]-1) for i in range(5)]
    w=[(1+t[i-1])*(1+t[(i+1)%5])/t[i]**2-1 for i in range(5)]
    a=t[0];b=t[4];d=a*a+b*b-1
    R=(t[2]*V[4]-V[1])**2+(t[2]**2-1)*(V[1]**2-1)
    D=w[1]**2+w[3]**2-1
    k=sqrt(D*R+(w[1]**2-1)*(w[3]**2-1))
    h=( (d*(2*R-1)+a*a*(2*w[3]**2-1)+b*b*(2*w[1]**2-1)-(2*t[2]**2-1))/(4*a*b))
    assert abs(k-h)<1e-8
    z=(k-w[1]*w[3])/D
    r=(1+t[1])/t[0]-w[0]*z
    s=(1+t[3])/t[4]-w[4]*z
    q0=z-1
    q1=-(1+t[4])/t[0]*z/r
    q4=-(1+t[0])/t[4]*z/s
    q2=((1+t[0])/t[1]-(1+w[1])/r)/w[1]
    q3=((1+t[4])/t[3]-(1+w[3])/s)/w[3]
    return t,w,z,[q0,q1,q2,q3,q4],r,s

def move(x,y,t,i,z):
    a=t[i];b=t[i-1];d=a*a+b*b-1
    h=x[i]
    return h+z*((1-d*h-a*a*y[i-1]-b*b*y[i])/(a*b)+z*(y[i-1]+y[i]))
def score(u,v,p,q):
    A,E=records(u,v)
    t,w,z,zs,r,s=params(u,v)
    x=[bend(c,p,q) for c in A]
    y=[bend(c,p,q) for c in E]
    C=move(x,y,t,0,z)
    G=[move(x,y,t,i,v) for i,v in enumerate(zs)]
    return (1/C**2+sum(1/a**2 for a in G))/(1+sum(1/a**2 for a in x)),x,y,C,G,u,v,p,q,z,zs,r,s
def sample(n):
    worst=None;col=[]
    for _ in range(n):
        b=[1]+[random.random()**2 for _ in range(4)]
        a,e=solve(b)
        if min(a+e)<1-1e-8:continue
        k=[1/r for r in a]
        co=[sqrt(x+y+x*y) for x,y in zip(k,k[1:]+k[:1])]
        l=[(co[i-1]+co[i])/(1+k[i]) for i in range(5)]
        i=l.index(min(l))
        j=1 if l[(i+1)%5]<=l[i-1] else -1
        u=l[(i+j)%5];v=l[(i-j)%5]
        p=sqrt((1+k[(i+j)%5])*4/(1+k[i])-4/(1+k[i])**2)
        q=2/(1+k[i])
        z=score(u,v,p,q)
        t,w,h,H,r,s=params(u,v)
        if min(w)<1-1e-9:continue
        if not worst or z[0]<worst[0]:worst=z
        col.append([u,v,p,q,h,*H,r,s,min(z[1]),max(z[1]),min(z[2]),max(z[2])])
    print("worst",worst);print("count",len(col))
    for i,d in enumerate(zip(*col)): print(i,min(d),max(d))
if __name__=="__main__":
    signal.alarm(300)
    sample(int(sys.argv[1]))
