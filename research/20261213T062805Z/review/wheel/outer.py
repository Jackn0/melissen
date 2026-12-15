"""Explore a five-shell by independent outer bends."""
from test import *
from math import exp,log


def solve(bends):
    # logarithms of radii X[0..4] radial, X[5] central
    e=[1/max(t,1e-10) for t in bends]
    mean=sum(bends)/5.
    U=[-log(mean*3.2)]*5+[-log(mean*4.58)]
    links=[[(i+4)%5,5,(i+1)%5,6+i,6+(i+4)%5] for i in range(5)]+[list(range(5))]
    for it in range(15):
        R=list(map(exp,U))+e
        A=[]
        for i,link in enumerate(links):
            row=[0.]*7
            row[-1]=2*pi
            x=R[i]
            for j,k in zip(link,link[1:]+link[:1]):
                y,z=R[j],R[k]
                h=sqrt(x*y*z/(x+y+z))
                row[-1]-=2*math.atan(h/x)
                for l in (j,k):
                    p=h/(x+R[l])
                    row[i]-=p
                    if l<6:row[l]+=p
            A.append(row)
        if max(abs(r[-1]) for r in A)<1e-11:
            a=[u/R[5] for u in R[:5]]
            e=[u/R[5] for u in R[6:]]
            return a,e
        for i in range(6):
            for j in range(i+1,6):
                p=A[j][i]/A[i][i]
                for k in range(i+1,7):A[j][k]-=A[i][k]*p
        for i in reversed(range(6)):
            A[i][-1]=(A[i][-1]-sum(A[i][j]*A[j][-1] for j in range(i+1,6)))/A[i][i]
        step=min(1.,2/max(abs(r[-1]) for r in A))
        U=[x+step*r[-1] for x,r in zip(U,A)]
    raise ArithmeticError(bends,U)

def shape(a,e):
    A=[];phi=0
    for i,x in enumerate(a):
        A.append(((1+x)*cos(phi),(1+x)*sin(phi),x))
        phi+=2*angle(1,x,a[(i+1)%5])
    E=[circle_pair(A[i],A[(i+1)%5],e[i]) for i in range(5)]
    if min(close(u,v) for u,v in combinations(A+E,2))<-1.e-5:return
    return A,E

def assess2(bends):
    a,e=solve(bends)
    if min(a+e)<1-1e-7:return
    s=shape(a,e)
    if not s:return
    A,E=s
    total=1+sum(t**2 for t in a)
    g=greedy(E)
    gg=sum(t[2]**2 for t in g)
    return gg/total,bends,a,e,E,g

def examples(n):
    import itertools
    best=1e6;count=0;below=0
    random.seed(371)
    for i in range(n):
        if i<8:
            bends=[1. if j==0 or i>>j-1&1 else 1e-3 for j in range(5)]
        else:
            bends=[1]+[random.random()**random.randint(1,4) for _ in range(4)]
        if min(bends)<1.e-4:bends=[max(b,1e-4) for b in bends]
        ans=assess2(bends)
        if not ans:continue
        count+=1
        if ans[0]<1:below+=1
        if ans[0]<best:
            best=ans[0]
            print("min",i,*ans,flush=True)
    print("results",n,count,below,best,flush=True)
if __name__=="__main__":
    signal.alarm(120)
    examples(int(sys.argv[1]))
