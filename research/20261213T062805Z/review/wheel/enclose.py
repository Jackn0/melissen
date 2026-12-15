from strip import *

def unpack(C):
    k,m,n,s=C
    return (m/k,n/k,1/k)
def pack(C):
    x,y,r=C
    return (1/r,x/r,y/r,(x*x+y*y-r*r)/r)
def flip(C):
    x,y,r=C
    return (x,y,-r)
def meets(C,E):
    x,y,r=C;X,Y,R=E
    return r-hypot(x-X,y-Y)-R
def variants(E):
    for i,j,k in combinations(range(5),3):
        for C in tangent(flip(E[i]),flip(E[j]),flip(E[k])):
            if min(meets(C,t) for t in E)<-1e-9:continue
            yield (i,j,k),C
    for i,j in combinations(range(5),2):
        x,y,r=E[i];X,Y,R=E[j];d=hypot(x-X,y-Y)
        a=.5+(R-r)/(2*d)
        C=(x+a*(X-x),y+a*(Y-y),.5*(d+r+R))
        if min(meets(C,t) for t in E)<-1e-9:continue
        yield (i,j),C

def satellites(C,E):
    A=[flip(C)]
    for i in range(5):
        x,y,r=E[i-1];X,Y,R=E[i]
        choices=[]
        for b in tangent(E[i-1],E[i],flip(C)):
            if (X-x)*(b[1]-y)-(Y-y)*(b[0]-x)>1e-8:continue
            if min(close(b,t) for t in E)<-1e-8:continue
            if meets(C,b)<-1e-7:continue
            choices.append(b)
        if not choices:return
        A.append(max(choices,key=lambda z:z[2]))
    return A

def trials(bends):
    a,e=solve(bends)
    if min(a+e)<1-1e-8:return
    L,u,v,p,q,*tail=convert(a,e)
    if min(tail[-5:])<1-1e-7:return
    A,EE=records(u,v)
    E=list(map(unpack,EE))
    total=1+sum(t**2 for t in a)
    D={}
    for name,C in variants(E):
        G=satellites(C,E)
        if G is None:continue
        if min(close(x,y) for x,y in combinations(G[1:],2))<-1e-6:continue
        k=[bend(pack(c),p,q) for c in G]
        D[name]=(sum(1/j**2 for j in k)/total,C[2],1/k[0],G)
    if not D:
        print("no variant",bends,a,e,L,u,v,p,q,E,list(variants(E)));raise ArithmeticError()
    return D,a,e,L,u,v,p,q,E

def examples(n):
    B={}
    X=[]
    for i in range(n):
        b=[1]+[random.random()**2 for _ in range(4)]
        T=trials(b)
        if not T:continue
        D=T[0];X.append((*T[3:8],len(D)))
        for what,key in (("best",lambda c:-c[0]),("minR",lambda c:c[1]),("max",lambda c:-c[2])):
            winner=min(D,key=lambda label:key(D[label]))
            value=D[winner][0]
            if what not in B or B[what][0]>value:B[what]=(value,i,b,winner,T)
    for col in zip(*X): print(min(col),max(col))
    print(len(X));print(*B.items(),sep="\n")
if __name__=="__main__":
    signal.alarm(120)
    examples(int(sys.argv[1]))
