"""Dyadic independent certificate that the unweighted renewal inequality fails.
All bends and all normalized gains are integer multiples of 2**-96.
CPU only, standard library only.
"""
from math import isqrt
from itertools import combinations
Q=1<<96
def root(A,h=1):
    lo,hi=zip(*A)
    def D(v):return h*sum(i*j for i,j in combinations(v,2))
    return sum(lo)+2*isqrt(D(lo)), sum(hi)+2*(isqrt(D(hi))+1)
def gain(k,d,M):
    # V_t of a circle, multiplying by d^2, t=1/(d*M)
    a,b=k
    c,e=d
    u=M*M
    X=max(0,(u*c*c-b*b)*Q)
    Y=max(0,(u*e*e-a*a)*Q)
    return X//(u*b*b),-(-Y//(u*a*a))
def greedy(A,d,M):
    lo=hi=ct=0
    stk=[A]
    while stk:
        f=stk.pop()
        k=root(f)
        x,y=gain(k,d,M)
        if y==0:continue
        lo+=x;hi+=y;ct+=1
        stk.extend((a,b,k) for a,b in combinations(f,2))
    return lo,hi,ct
def octa(A,d,M):
    lo=hi=ct=0
    w=root(A,2)
    X=[]
    for a,b in combinations(A,2):
        k=(w[0]+a[0]+b[0],w[1]+a[1]+b[1])
        X.append(k)
        x,y=gain(k,d,M)
        assert x>0
        lo+=x;hi+=y;ct+=1
        x,y,n=greedy([a,b,k],d,M)
        lo+=x;hi+=y;ct+=n
    X=X[::-1]
    for i in range(3):
        x,y,n=greedy([A[i],X[i-1],X[i-2]],d,M)
        lo+=x;hi+=y;ct+=n
    x,y,n=greedy(X,d,M)
    return lo+x,hi+y,ct+n
def deficit(A,d,M):
    x,y,n=greedy(A,d,M)
    a,b,m=octa(A,d,M)
    return (x-b,y-a,n,m)
def display(tag,x,y,*extras):
    W=10**11
    print(tag,x*W//Q,-(-y*W//Q),*extras)
def verify(inp,M):
    print("bends",inp,"threshold 1/",M," units of first radius")
    A=[(v*Q,v*Q) for v in inp]
    d=root(A)
    x,y,n,m=deficit(A,d,M)
    assert x>0
    display("parent",x,y,n,m)
    for a,b in combinations(A,2):
        r,s,n,m=deficit([a,b,d],d,M)
        assert r>0
        display("child ",r,s,n,m)
        x-=s;y-=r
    display("diff  ",x,y)
    assert y<0
if __name__=="__main__":
    verify([1,1,1],5)
    verify([0,1,100],1000)
