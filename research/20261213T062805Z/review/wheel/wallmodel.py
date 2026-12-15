"""Exploration only. Superseded by corner.cpp. Some pre-certificate wall angles used a tangency assumption that fails for neighboring walls."""
from walltry import *
def data(h,g,f,j=None):
    x=[h*h,g*g,None,None,f*f]
    c=lambda a,b:sqrt(a*a+b*b+a*a*b*b)
    M=c(h,g);N=c(h,f);L=(M+N)/(1+h*h)
    Y=[1+M-h*g,None,None,None,1+N-h*f]
    if j is None:
        a=sqrt(Y[0]*Y[4]/(1+L))
        u=(Y[0]/a+1)/L;v=(Y[4]/a+1)/L
        Y[1]=(1+u)/Y[0]
    else:
        U=c(g,j);Y[1]=1+U-g*j
        u=(M+U)/(1+g*g)
        v=(u+1)/(L*u-1)
    T=(v+1)/u
    Y[3]=(1+v)/Y[4];Y[2]=L*u/Y[3]
    err=Y[1]*Y[2]-L*v
    t=[1/(y-1) for y in Y]
    x[2]=u*u*(1+x[1])-2*u*M+x[0]
    x[3]=v*v*(1+x[4])-2*v*N+x[0]
    C=[M,u*(1+x[1])-M,0,v*(1+x[4])-N,N]
    C[2]=T*(1+x[2])-C[1]
    y=[1+t[i]**2*(x[i]+x[(i+1)%5])-2*t[i]*C[i] for i in range(5)]
    d=(L-Y[0]-Y[4]+2)*t[0]*t[4]
    D=(u-Y[0]-Y[1]+2)*t[0]*t[1]
    return x,y,t,d,D,u,v,L,err
def double(h,g,f):
    m=lambda j:data(h,g,f,j)
    a=0.;b=1.
    if m(a)[-1]>0 or m(b)[-1]<0:return
    for _ in range(42):
        c=(a+b)/2
        if m(c)[-1]<0:a=c
        else:b=c
    return m((a+b)/2)
def replacement(x,y,t,d,D,u,v,L,err):
    a=1/x[0];s=sqrt(1-d*d)
    H=d*sqrt(a)/(2*s)
    def weight(l,i):
        q=H*sqrt(max(0,y[i]))
        return 1+2*(l-1)/(1+2*q+sqrt((1+2*q)**2+4*q*(l-1)))
    w1=(1+t[0])*(1+t[2])/t[1]**2-1
    w3=(1+t[4])*(1+t[2])/t[3]**2-1
    l=(1+t[1])/t[0]
    k=(1+t[3])/t[4]
    U=2*((t[2]*v-u)**2+(t[2]**2-1)*(u*u-1))-1
    K=2*H*H*y[2]
    T=1+(w1*w1+w3*w3-1)/(s*s)-2*K
    g=T*T-4*K*(U-1)
    W=1+2*(U-1)/(T+sqrt(max(0,g)))
    W=min(W,weight(l,1)**2,weight(k,3)**2)
    z=W-1; w=sqrt(W); R=a*W
    r=(l-H*sqrt(max(0,y[1]))*z)/w
    b=(k-H*sqrt(max(0,y[3]))*z)/w
    c=sqrt((U-1-T*z+K*z*z)/(2*W)+1)
    Q0=R*(d/(1+s))**2
    Q1=((1-H*sqrt(x[1])*z)/w-1)/r
    Q4=((1-H*sqrt(x[4])*z)/w-1)/b
    def sat(h,r,p):
        F=r*r+c*c-1
        J=F-(r*r-1)*h*h
        return p/h-r*sqrt(max(0,J))/(F*h)-r*c/F, J
    Q2,J=sat(w1,r,(1+t[0])/t[1])
    Q3,K0=sat(w3,b,(1+t[4])/t[3])
    Q=[0,Q1,Q2,Q3,Q4]
    result=[R,Q0]+[1/move(x,y,t,i,Q[i]) for i in range(1,5)]
    score=sum(j*j for j in result)/(1+sum(1/i**2 for i in x))
    return score,Q,result,[s,g,T,W,w1,w3,r,b,c,J,K0,Q0/a]

def examples(n,dual=False):
    best=None;cols=[];cases=0;bad=[]
    for i in range(n):
        h=random.uniform(.36,1)
        g=random.uniform(.45,1)
        f=random.uniform(g,1) if not dual else random.uniform(.45,1)
        try:V=double(h,g,f) if dual else data(h,g,f)
        except (ValueError,ZeroDivisionError):continue
        if V is None:continue
        x,y,t,d,D,u,v,L,e=V
        if not 0<d<1 or min(t)<1 or min(x+y)<-1e-6 or max(x+y)>1+1e-6:continue
        if dual and (not 0<D<1 or d*d+D*D<1):continue
        cases+=1
        if dual:
            cols.append([h,g,f,*x,*y,d,D,*t]);continue
        try: M=replacement(*V)
        except (ValueError,ZeroDivisionError) as exc:
            bad.append((h,g,f,V,str(exc)));continue
        if not best or M[0]<best[0]:best=M[0],h,g,f,V,M
        cols.append([h,g,f,d,*x,*y,*M[1],*M[3]])
    print(n,dual,cases,best,len(bad),bad[:1])
    for i,col in enumerate(zip(*cols)):print(i,min(col),max(col))

if __name__=="__main__":
    signal.alarm(120)
    examples(int(sys.argv[1]),len(sys.argv)>2)
