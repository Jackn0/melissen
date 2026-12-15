from math import sqrt
from itertools import product

def shape(x,z):
    H=sqrt(1+x*x*z*(1-z))
    c=1+x*x-2*x*H
    if c< -1e-10:return
    a,b=x*x*z,x*x*(1-z)
    c=max(0.,c)
    s=x*(H-x)
    mu=(1+c)*x*H/2
    return a,b,c,s,mu

def pair(p,q):
    a,x=p;b,y=q
    return a*b,a*y+b*x
def add(*args):return (sum(x[0] for x in args),sum(x[1] for x in args))
def disk(a,b,c):
    m,n=add(pair(a,b),pair(b,c),pair(c,a))
    k=sqrt(m)
    return add(a,b,c,(2*k,n/k))

class Check:
    def __init__(self,h,limit):
        self.a,self.b,self.c,self.s,self.mu=h
        self.limit=limit
        self.events=[]
    def atom(self,r,wt,mode=0):
        k,dk=r
        if k>self.limit:return False
        # mode =+1: keep exact and add integrated remainder. -1: only integrated
        val=2*dk/k**3 if mode>=0 else 0
        self.events.append((1/k**2,val+wt/k**2,wt))
        return True
    def tree(self,x,y,z,wt=0,mode=0):
        d=disk(x,y,z)
        if self.atom(d,wt,mode):
            self.tree(x,y,d,wt,mode)
            self.tree(x,z,d,wt,mode)
            self.tree(y,z,d,wt,mode)
    def along(self,a,b,c,start,w,n):
        # disks j>=start and both side cells j>=start+1
        A=(a,0);B=(b,0)
        for j in range(start,start+n+1):
            r=(c+(a+b)*j*j+2*j*self.s,2*w*((a+b)*j+self.s))
            at=j==start+n
            weight=w if at else 0
            mode= -1 if at and w>0 else int(at)
            if not self.atom(r,weight,mode):break
            if j>start:
                self.tree(A,d,r,weight,mode)
                self.tree(B,d,r,weight,mode)
            d=r
    def run(self,n):
        a,b,c,s,mu=self.a,self.b,self.c,self.s,self.mu
        D=1+c
        self.along(a,b,c,1,D/4,n)
        X=(1,mu);C=(c,0)
        top=1e-10
        for x,y in [(a,b),(b,a)]:
            self.along(x,c,y,2,-D/2,n)
            prev=x,0
            for j in range(1,int(sqrt(self.limit))+1):
                k=x+D*j*j+2*j*(x+c+s)
                if j==1:top=max(top,1/k**2)
                if k>self.limit:break
                t=j*(j+1)
                z= -D*t*(D*(t+1)+(x-y)*(2*j+1)-3*s)/6
                r=k,z
                self.tree(prev,r,X)
                if j>1:
                    self.atom(r,0)
                    self.tree(prev,r,C)
                prev=r
        self.events.extend([(top,0,0),(1/self.limit**2,0,0)])
        val=wt=0
        lo=1e100
        at=0
        for pos,v,w in sorted(self.events,reverse=True):
            jump=v-w*pos
            q=val-wt*pos+min(0,jump)
            if pos<=top and q<lo:lo=q;at=pos
            val+=v;wt+=w
        return lo,sqrt(at)
if __name__=='__main__':
    import sys
    n=int(sys.argv[1])
    L=int(sys.argv[2])
    s=int(sys.argv[3])
    scores=[]
    for i,j in product(range(s+1),range(s//2+1)):
        x=i/s;z=j/s
        h=shape(x,z)
        if h is None:continue
        v=Check(h,L).run(n)
        scores.append((v,x,z))
    print(n,L,s,len(scores),sum(1 for (v,_),x,z in scores if v<0),sorted(scores)[:4])
