"""Exploration only. Superseded by corner.cpp. Some pre-certificate wall angles used a tangency assumption that fails for neighboring walls."""
from wallmodel import *

def general(x,y,t,d,D,u,v,L,err,dual=False):
    h,g,f,j=[sqrt(x[i]) for i in (0,1,4,2)]
    M=1/t[0]+h*g;N=1/t[4]+h*f
    m=g-h/t[0]; n=f-h/t[4]; Z=(1+h*h)/(t[0]*t[4])
    s=(h*h-m*n)/Z
    if dual:
        m1=h-g/t[0];n1=j-g/t[1];Z1=(1+g*g)/(t[0]*t[1])
        S=(g*g-m1*n1)/Z1
    else:
        S=0
    if s<=0 or S<0:return
    T1=(m*n+h*h)/Z;T2=h*(n-m)/Z
    q=2/(1+h*h);p=q*M
    a=1/x[0]
    H=d*sqrt(a)/2
    l=(D+t[1])/t[0]
    k=(1+t[3])/t[4]
    w1=(D+t[0])*(1+t[2])/t[1]**2-1
    w3=(1+t[4])*(1+t[2])/t[3]**2-1
    U=2*((t[2]*v-u)**2+(t[2]**2-1)*(u*u-1))-1
    K=2*H*H*y[2]
    k2=(u*u+v*v)*t[2]**2-2*u*v*t[2]
    X=2*k2/u+2*t[2]*(t[2]*v/u-1);Y=2*t[2]**2-1
    T=(k2*q-Y+a*y[2])*T1+(k2*p-X)*T2+s*(1+a*y[2])
    g0=T*T-4*K*(U-1)
    def weight(l,i):
        w=H*sqrt(max(0,y[i]))
        return 2*(l*l-1)/(s+2*l*w+sqrt(s*s+4*l*s*w+4*w*w))
    if dual:
        B=1/x[1]
        z1=(2*S*math.sqrt(a*B)+D*(B-a))/(d*a*S+s*a*D)
    else:z1=weight(l,1)
    z2=2*(U-1)/(T+sqrt(max(0,g0)))
    z3=weight(k,3)
    z=min(z1,z2,z3)
    W=1+s*z;w=sqrt(W); R=a*W
    if dual:
        r=sqrt((D*(2*S*sqrt(a*B)+D*B-d*a*z*S))/R + S*S)
        b0=D*h/(2*g)
        v0=S*(1-H*g*z)+b0
        Q1=B*(2*v0/(S*w+sqrt(S*S*W+4*b0*v0)))**2
    else:
        r=(l-H*sqrt(max(0,y[1]))*z)/w
        Q1=((1-H*g*z)/w-1)/r
    b=(k-H*sqrt(max(0,y[3]))*z)/w
    c=sqrt((U-1-T*z+K*z*z)/(2*W)+1)
    Q0=R*(d/(1+s))**2
    Q4=((1-H*f*z)/w-1)/b
    def sat(h,r,p):
        F=r*r+c*c-1
        J=F-(r*r-1)*h*h
        return p/h-r*sqrt(max(0,J))/(F*h)-r*c/F,J
    Q2,J=sat(w1,r,(D+t[0])/t[1])
    Q3,K0=sat(w3,b,(1+t[4])/t[3])
    Q=[0,Q1,Q2,Q3,Q4]
    result=[R,Q0]+[(Q1 if i==1 and dual else 1/move(x,y,t,i,Q[i])) for i in range(1,5)]
    score=sum(j*j for j in result)/(1+sum(1/i**2 for i in x))
    return score,Q,result,[s,S,g0,T,W,w1,w3,r,b,c,J,K0,Q0/a,z1,z2,z3,z]
def trial(n,dual=False):
    worst=None;N=0;bad=0;cols=[]
    for _ in range(n):
        h=random.uniform(.35,1);g=random.uniform(.45,1)
        f=random.uniform(.5,1)
        try:V=double(h,g,f) if dual else data(h,g,f)
        except (ValueError,ZeroDivisionError):continue
        if not V:continue
        x,y,t,d,D,u,v,L,err=V
        if not 0<d<1 or min(t)<1 or min(x+y)<-1e-6 or max(x+y)>1+1e-6:continue
        if dual and (not 0<D<1 or d*d+D*D<1 or d<D):continue
        try:M=general(*V,dual)
        except (ValueError,ZeroDivisionError):bad+=1;continue
        if not M:continue
        N+=1
        if not dual:
            R=replacement(*V)
            if abs(R[0]-M[0])>1e-5:print("error",h,g,f,V,R,M);return
        cols.append([h,g,f,d,D,*M[1],*M[3]])
        if not worst or M[0]<worst[0]:
            worst=M[0],V,M
    print(N,bad,worst)
    for i,col in enumerate(zip(*cols)):print(i,min(col),max(col))

if __name__=="__main__":
    signal.alarm(120)
    trial(int(sys.argv[1]),len(sys.argv)>2)
