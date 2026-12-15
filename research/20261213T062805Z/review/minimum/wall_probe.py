from math import sqrt,hypot
from itertools import combinations
from probe import other

WALL=None
a=(7+4*sqrt(3))/3
b=other(a)
h=1+sqrt(3)+sqrt(b*(b+2))
D=2+2*sqrt(a)
outer=[WALL,(-D,a,a),(0,h,b),(D,a,a)]

def close(t,z):
    if t is None:return z[1]-z[2]
    x,y,r=t;X,Y,R=z
    return hypot(x-X,y-Y)-r-R

def tangent(t,u,v):
    if v is None:t,v=v,t
    if u is None:t,u=u,t
    x0,y0,r0=v
    def eq(q):
        if q is None:return (0,1,-1,0)
        x,y,r=q
        return (2*(x-x0),2*(y-y0),2*(r-r0),x*x+y*y-r*r-x0*x0-y0*y0+r0*r0)
    a,b,c,d=eq(t);e,f,g,h=eq(u)
    M=a*f-b*e
    if abs(M)<1e-12:return
    x=(d*f-b*h)/M;y=(a*h-d*e)/M
    X=(-c*f+b*g)/M;Y=(-a*g+c*e)/M
    A=X*X+Y*Y-1;B=2*(X*(x-x0)+Y*(y-y0)-r0)
    C=(x-x0)**2+(y-y0)**2-r0*r0
    if abs(A)<1e-12: roots=[-C/B] if abs(B)>1e-12 else []
    elif B*B>=4*A*C-1e-11:roots=[(-B+s*sqrt(max(0,B*B-4*A*C)))/(2*A) for s in (-1,1)]
    else: roots=[]
    for r in roots:
        if r>0:yield x+r*X,y+r*Y,r

def fill(E,top=h):
    result=[]
    for u,v,w in combinations(E,3):
        for z in tangent(u,v,w):
            if abs(z[0])>D or z[1]>top or z[2]<.1:continue
            if all(close(t,z)>=-1e-8 for t in E) and all(hypot(z[0]-q[0],z[1]-q[1])>1e-8 for q in result):result.append(z)
    return sorted(result,key=lambda z:-z[2])

def beam(bdry,n,top=h):
    work={(): (0,[])}
    for j in range(n):
        news={}
        for _,(score,Q) in sorted(work.items(),key=lambda t:-t[1][0])[:100]:
            for z in fill(bdry+Q,top):
                P=Q+[z];k=tuple(sorted(tuple(round(x,6) for x in t) for t in P))
                news[k]=score+z[2]**2,P
        if not news:return
        work=news
        print(j+1,max(work.values()))
if __name__=="__main__":beam(outer,5)
