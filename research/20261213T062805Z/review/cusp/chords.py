"""Interval reweighting for nonnegative mass functionals monotone and convex in s."""
from fractions import Fraction as Q
from math import floor,ceil
from pathlib import Path
P=10**12
def read(raw,out):
 a,b,l,h=map(int,raw.open().readline().split())
 if a!=b or l<=0:raise ValueError
 rows=[list(map(int,row.split())) for row in out.read_text().splitlines()]
 norm=Q(sum(r[2]+r[3] for r in rows),l+h)
 return a,norm,[(u,v,*[Q(x,h if i%2==0 else l) for i,x in enumerate(m)]) for u,v,*m in rows]
def combine(A,B,C,header,table):
 a,p,r=A;b,q,s=B;c,t,u=C
 assert a<b and (b<c or c<a)
 # 10 / ((1-theta)p+theta q)
 def bound(r,s,u):
    out=[]
    for i in range(0,len(r),2):
        lo=min(r[i]/p,s[i]/q)
        hi=max(r[i+1]/p,s[i+1]/q)
        if c>b:
            lo=min(lo,(s[i]+(b-a)*(s[i]-u[i+1])/(c-b))/p)
        else:
            lo=min(lo,(r[i]+(b-a)*(r[i]-u[i+1])/(a-c))/q)
        out.append(max(0,floor(lo*10*P)))
        out.append(ceil(hi*10*P))
    return out
 assert len(r)==len(s)==len(u)
 Path(header).write_text(f'{a} {b} {floor(10*P/max(p,q))} {ceil(10*P/min(p,q))}\n')
 with Path(table).open('w') as f:
    for x,y,z in zip(r,s,u):
        assert x[:2]==y[:2]==z[:2]
        print(*x[:2],*bound(x[2:],y[2:],z[2:]),file=f)
