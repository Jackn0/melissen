"""Truncation when some core disks are below the threshold.

Use a convexity lower bound along one infinite cusp. All arithmetic controlling
acceptance is integer. The infinite comparison itself is proved in LOCAL.md.
"""
import signal,sys
from math import isqrt
from collections import Counter
from coeff import coeff,require,U
S=1<<60


def rounded(n,d,upper):
    return (n+d-1)//d if upper else n//d


def root(n,upper):
    return isqrt(n)+int(upper)


class Test:
    def __init__(self,faces,coeffs):
        self.faces=faces[1:]
        self.row=coeffs
        self.p=coeffs[0][3][0]//2
        require(self.p>=U,"p lower")
        require(all(any(i>=4 for i in t) for t in self.faces),"second core incident")
        self.tally=Counter()
        self.minimum=S*U
        self.depth=0

    def curv(self,x,y,up):
        b=rounded(x*x,U,up)
        a=rounded(b*y,U,up)
        s=root(a*b+U*(a+b),up)
        return a,b,s,[a,b,U]+[rounded(sum(c[up]*v for c,v in zip(row,(a,b,U,s))),U,up) for row in self.row]

    def cell(self,x,X,y,Y,extra):
        a,b,s,small=self.curv(x,y,False)
        A,B,S0,large=self.curv(X,Y,True)
        bottom=rounded(U*U*S,max(large)**2,False)
        top=rounded(U*U*S,min(small[4:])**2,True)
        data=[]
        def add(k,w):
            r2=rounded(U*U*S,k*k,w<0)
            if r2>bottom:
                data.append((r2,w))
                return True
            return False
        def tree(u,v,l,w):
            k=u+v+l+2*root(u*v+v*l+l*u,w>0)
            if add(k,w):
                tree(u,v,k,w)
                tree(v,l,k,w)
                tree(l,u,k,w)
        def chain(c,d,h,j,w):
            def bend(i):
                return U+rounded((c+d)*i*i+2*i*h*U,U*U,w>0)
            v=bend(j)
            if add(v,w):
                prev=bend(j-U)
                tree(c,prev,v,w)
                tree(d,prev,v,w)
        for v in small[3:]:add(v,-U)
        for i,j,k in self.faces:tree(small[i],small[j],small[k],-U)
        n,lam=divmod(self.p,U)
        for j in range(1,n+extra+1):chain(A,B,S0,j*U,U)
        if lam:chain(A,B,S0,(n+extra+1)*U,lam)
        for j in range(1,extra+1):chain(a,b,s,self.p+j*U,-U)
        data.extend([(bottom,0),(top,0)])
        self.tally['events']+=len(data)
        slope=flat=0
        margin=U*S
        for y0,w in sorted(data,reverse=True):
            if y0<=top:
                diff=flat-y0*slope
                if diff<=0:return False
                margin=min(margin,diff)
            flat+=w*y0
            slope+=w
        self.minimum=min(self.minimum,margin)
        self.tally['used'+str(extra)]+=1
        return True

    def visit(self,x=0,X=U,y=0,Y=U,d=0):
        self.tally['visits']+=1
        # A small exact prefix often suffices. A longer one is allowed.
        if self.cell(x,X,y,Y,0) or (d>=10 and self.cell(x,X,y,Y,1)) or (d>=18 and self.cell(x,X,y,Y,5)):
            self.tally['ok']+=1
            self.depth=max(self.depth,d)
            return
        require(d<32,('unresolved',x,X,y,Y))
        if 2*(X-x)*U >= X*(Y-y):
            mid=(x+X)//2
            self.visit(x,mid,y,Y,d+1);self.visit(mid,X,y,Y,d+1)
        else:
            mid=(y+Y)//2
            self.visit(x,X,y,mid,d+1);self.visit(x,X,mid,Y,d+1)


def run(m):
    totals=Counter()
    for i,(f,c) in enumerate(coeff(m)):
        test=Test(f,c)
        test.visit()
        require(test.tally['visits']==2*test.tally['ok']-1,'bad count')
        print(m,i,dict(test.tally),'depth',test.depth,'min margin',test.minimum,flush=True)
        totals.update(test.tally)
    print('PASS',m,i+1,dict(totals),flush=True)


if __name__=='__main__':
    signal.alarm(600)
    for m in map(int,sys.argv[1:]):run(m)
