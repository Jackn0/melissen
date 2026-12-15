from slider import *

def records(u,v):
    L=(u+v+1)/(u*v)
    V=[L,u,(v+1)/u,(u+1)/v,v]
    t=[1/(V[(i+3)%5]-1) for i in range(5)]
    A=[(0,0,1,4)]
    for b,x in zip((1,u,v,1),(0,2/u,2*(L-1/v),2*L)):
        A.append((b*b,b*b*x,1,b*b*x*x))
    E=[]
    E.append((t[0]**2,2*t[0],2*t[0]**2-1,4*t[0]**2))
    for i in range(1,4):
        (a,b)=((1,u),(u,v),(v,1))[i-1]
        x=A[i][1]/A[i][0]
        k=(a*a+b*b)*t[i]**2-2*t[i]*a*b
        m=k*x+2*t[i]*(t[i]*b/a-1)
        E.append((k,m,2*t[i]**2-1,2*x*m-k*x*x+4/a**2*t[i]**2))
    E.append((t[4]**2,2*L*t[4]**2-2*t[4],2*t[4]**2-1,4*L*L*t[4]**2-8*L*t[4]+4*t[4]**2))
    return A,E

def bend(C,p,q):
    k,x,y,s=C
    return (k*(p*p+q*q)-2*(x*p+y*q)+s)/(2*q)
def ID(C,D):
    k,x,y,s=C
    K,X,Y,S=D
    return (k*S+K*s)/2-x*X-y*Y

def convert(a,e):
    k=[1/r for r in a]
    i=k.index(max(k))
    k=k[i:]+k[:i];e=e[i:]+e[:i]
    co=[sqrt(x+y+x*y) for x,y in zip(k,k[1:]+k[:1])]
    l=[(co[i-1]+co[i])/(1+k[i]) for i in range(5)]
    L,u,v=l[0],l[1],l[4]
    p=sqrt((1+k[1])*4/(1+k[0])-4/(1+k[0])**2)
    q=2/(1+k[0])
    A,E=records(u,v)
    # check
    for i in range(5):
        assert abs(bend(A[i],p,q)-k[i])<2e-7,(a,e,l,p,q,A,E,[bend(x,p,q) for x in A],k)
        assert abs(bend(E[i],p,q)-1/e[i])<2e-7,(a,e,l,p,q,A,E,[bend(x,p,q) for x in E],e)
        assert abs(ID(E[i],E[i-1])-1)<1e-7
    return [L,u,v,p,q,p-L]+l[2:4]+[1/x for x in e]+[k[0],k[1],min(k)]+[ID(E[i-1],E[(i+1)%5]) for i in range(5)]
def example(n):
    X=[]
    for i in range(n):
        b=[1]+[random.random()**2 for _ in range(4)]
        try:a,e=solve(b)
        except ArithmeticError:continue
        if min(a+e)<1-1e-7:continue
        x=convert(a,e);X.append(x)
    for i,col in enumerate(zip(*X)): print(i,min(col),max(col))
    print("cases",len(X))

if __name__=="__main__":
    signal.alarm(300)
    example(int(sys.argv[1]))
