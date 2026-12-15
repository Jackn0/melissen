from outer import *

def slide(X,A,B,r):
    x,y,u=A;X1,Y1,v=B
    e=complex(X1-x,Y1-y)/(u+v)
    p=complex(x,y)+u*e
    sig=1 if ((complex(*X[:2])-p)/e).imag>0 else -1
    z=p+e*complex((u-v)/(u+v)*r,sig*2*sqrt(u*v/(u+v)*r*(1+r/(u+v))))
    return z.real,z.imag,r

def replace(A,E,C):
    J=[C]
    for i,X in enumerate(A):
        lo,hi=0.,X[2]
        for _ in range(30):
            r=(lo+hi)/2
            B=slide(X,E[i-1],E[i],r)
            if close(B,C)>=0:lo=r
            else:hi=r
        J.append(slide(X,E[i-1],E[i],lo))
    assert min(close(x,y) for x in J for y in J+E if x!=y)>-1e-5
    return J

def assess3(bends,primary='max'):
    a,e=solve(bends)
    if min(a+e)<1-1e-7:return
    s=shape(a,e)
    if not s:return
    A,E=s
    total=1+sum(t**2 for t in a)
    if primary=='max': C=candidates(E,[])[0]
    else:C=(0,0,min(hypot(x,y)-r for x,y,r in E))
    g=replace(A,E,C)
    gg=sum(t[2]**2 for t in g)
    return gg/total,bends,a,e,g

def examples(n):
    best=1e6;count=0;below=0
    random.seed(371)
    for i in range(n):
        bends=[1]+[random.random()**random.randint(1,4) for _ in range(4)]
        if min(bends)<1.e-4:bends=[max(b,1e-4) for b in bends]
        ans=assess3(bends,sys.argv[2] if len(sys.argv)>2 else "max")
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
