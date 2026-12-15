"""Exact checks for the octahedron reduction, using formal polynomial arithmetic.
No modules or input data of the original certificate are used except for the log census.
"""
from pathlib import Path
from itertools import product
from collections import Counter
R=Path(__file__).resolve().parents[1]

# Polynomial over Z[a,b,c,s,r,u,j,l]/(s^2-ab-bc-ca,r^2-2).
N=8
E=[tuple(int(i==j) for j in range(N)) for i in range(N)]
class P(dict):
    def __init__(self,x=0):
        if type(x) is int: x={(0,)*N:x}
        super().__init__((k,v) for k,v in x.items() if v)
    def __add__(self,u):
        ans=Counter(self)
        ans.update(P(u))
        return P(ans)
    __radd__=__add__
    def __neg__(self):return P({k:-v for k,v in self.items()})
    def __sub__(self,u):return self+-P(u)
    def __rsub__(self,u):return P(u)+-self
    def __mul__(self,u):
        ans=Counter()
        for (x,v),(y,w) in product(self.items(),P(u).items()):
            k=[i+j for i,j in zip(x,y)]
            if k[4]>=2:k[4]-=2;w*=2
            if k[3]>=2:
                k[3]-=2
                for i in range(3):
                    m=k[:];m[i]+=1;m[(i+1)%3]+=1
                    ans[tuple(m)]+=v*w
            else:ans[tuple(k)]+=v*w
        return P(ans)
    __rmul__=__mul__
    def __pow__(self,k):
        if k<0:raise ValueError()
        out=P(1)
        for _ in range(k):out=out*self
        return out

def check():
    a,b,c,s,r,u,j,l=[P({k:1}) for k in E]
    q=a+b;d=c+q+2*s;e=c+4*q+4*s
    F=2*(q+c+r*s)
    x,y,z=F-a,F-b,F-c
    A=[(a,c,y),(b,c,x),(a,y,z),(b,x,z),(c,x,y),(x,y,z)]
    G=[(a,c,d),(b,c,d),(a,d,e),(b,d,e)]
    roots=[s+r*(a+c),s+r*(b+c)]+[r*(a+b+c+i)+3*s for i in (a,b,c)]+[2*r*(a+b+c)+5*s]
    roots+= [a+c+s,b+c+s,a+d+q+s,b+d+q+s]
    for (a0,b0,c0),s0 in zip(A+G,roots):
        assert a0*b0+b0*c0+c0*a0==s0*s0
    print("PASS 10 face radicals")
    # Shifted chain, then coordinates of the two adjacent disks.
    k=lambda v:c+q*v*v+2*s*v
    assert k(1)==d and k(2)==e and k(r)==z
    assert (s+q*j)**2==a*b+q*k(j)
    assert k(j+1)==k(j)+q+2*(s+q*j)
    h=j*j-l*(1-l);g=(j+1)**2-l*(1-l)
    assert h*g+l*(h+g)==(j*j+j+l*l)**2
    print("PASS shifted chain and side radical")
    # Use a,b,c as formal alpha,beta,gamma. Preserve their independence here.
    # Treat a separate variable u as kappa and j as j+u in (P).
    V=a+b+u
    W=2*a+u
    Z=a+b-c
    L=a*((j-1)**2-l*(1-l))+b*(j*j-l*(1-l))+c*l+u*(j*j-j+l*l)
    assert 4*V*L-(2*V*j-W)**2-(Z-2*l*V)**2==4*a*b-u*u-Z*Z
    print("PASS coefficient formula for every projected address")

def children(f):
    a,b,c,s=f
    k=tuple(i+j+h+2*z for i,j,h,z in zip(*f))
    for x,y in [(a,b),(b,c),(a,c)]:
        yield (x,y,k,tuple(i+j+z for i,j,z in zip(x,y,s)))

def addresses():
    start=tuple(e[:4] for e in E[:4])
    todo=[start];small=[]
    while todo:
        tri=todo.pop()
        nxt=list(children(tri))
        a,b,c,k=nxt[0][2]
        assert 4*a*b-k*k-(a+b-c)**2==-1
        assert a+b>=c and a+c>=b and b+c>=a
        if a+b+k>=20:continue
        small.append((a,b,c,k));todo+=nxt
    assert sorted(small)==sorted([(1,1,1,2),(4,4,1,4),(4,1,4,4),(9,1,9,6),(1,4,4,4),(1,9,9,6)])
    print('PASS six addresses with A<20')

def inventory():
    lines=(R/'search/project_checked.log').read_text().splitlines()
    assert len(lines)==513
    U=1<<30
    totals=[0]*3
    for j,line in enumerate(lines[:-1]):
        t=line.split()
        x,y=j//16*U//32,j%16*U//16
        assert [int(s) for s in t[:6]]==[j,0,x,x+U//32,y,y+U//16]
        assert 0<=int(t[7])<U//100 and int(t[8])>=0 and int(t[9])<=48*U
        for i in range(3):totals[i]+=int(t[12+i])
    print("PASS 512 boxes:",totals)
    assert totals==[25508,332567,6919408728]
    lines=(R/'search/finite_check.log').read_text().splitlines()
    assert len(lines)==34
    for i,line in enumerate(lines[1:-1]):
        args=[int(s.split('=')[-1]) for s in line.split()]
        assert args[0]==i and 4*args[1]==3*args[2]+(i+1) and args[-1]>0
    print("PASS 32 finite blocks:",args[1:4])

if __name__=='__main__':
    check();addresses();inventory()
