"""Exact counterexamples to two *prescribed* ways of re-embedding after deletion.
Neither example is a counterexample to the conjecture. Pure integer proof checks.
"""
from math import isqrt
from fractions import Fraction as F
from itertools import combinations

# (exterior radii R,R,1, inverse threshold q, deleted x, cyclic ring, graph,
# approximate curvatures and widths for the old graph and both new graphs).
CASES = [
    (2,38,5,(4,3,6,2),
     ((0,1,3),(0,3,4),(0,4,2),(2,4,5),(2,5,6),(2,6,1),(1,6,3),(3,6,5),(3,5,4)),
     [((52917960675,80450849719,127082039325,80450849719),(225,227,254,227)),
      ((61622776602,66622776602,66622776602),(182,176,176)),
      ((42360679775,109721359550,109721359550),(160,173,173))]),
    (20,49,10,(8,7,6,3),
     ((0,1,3),(0,3,4),(0,4,2),(2,4,5),(2,5,6),(2,6,7),(2,7,8),(2,8,9),(2,9,1),
      (1,9,3),(3,9,8),(3,8,10),(3,10,6),(3,6,5),(3,5,4),(6,10,7),(7,10,8)),
     [((18225116996,47096507854,108867974258,144159879018,274288392297,108867974258,47096507854,281788223486),
       (440,388,473,541,565,507,401,578)),
      ((18338845846,46131317030,103032638656,128356109119,490697841777,103032638656,46131317030),
       (388,347,418,465,502,442,357)),
      ((18102264607,48180673259,115611328045,163292001304,163292001304,115611328045,48180673259),
       (386,348,417,454,454,417,348))])
]

def check(b):
    if not b:
        raise ValueError('Unproved step')

def topology(faces,n,primitive):
    link=[{} for _ in range(n)]
    for a,b,c in faces+((0,2,1),):
        check(0<=min(a,b,c) and max(a,b,c)<n and len({a,b,c})==3)
        for _ in range(3):
            check(b not in link[a])
            link[a][b]=c
            a,b,c=b,c,a
    check(len(faces)==2*n-5)
    for a,m in enumerate(link):
        check(len(m)>=3)
        b=next(iter(m))
        seen=set()
        while b not in seen:
            seen.add(b)
            check(a in link[b])
            b=m[b]
        check(b==next(iter(m)) and seen==set(m))
        if primitive:
            for b,c in combinations(m,2):
                if c in link[b]:
                    check(m[b]==c or m[c]==b)
    seen={0}
    for _ in range(n):
        seen=seen.union(*(link[i] for i in seen))
    check(len(seen)==n)
    return link

def erase(faces,n,x,ring):
    adj=topology(faces,n,True)
    check(3<=x<n and len(adj[x])==len(ring)==4)
    check(tuple(adj[x][i] for i in ring)==ring[1:]+ring[:1])
    keep=tuple(t for t in faces if x not in t)
    for j in (0,1):
        a,b,c,d=ring[j:]+ring[:j]
        check(c not in adj[a])
        ff=keep+((a,b,c),(a,c,d))
        g=tuple(tuple(i-(i>x) for i in t) for t in ff)
        topology(g,n-1,False)
        yield g

def angle_sign(faces,K,i,upper):
    L=H=1
    l=h=0
    for t in faces:
        if i not in t:
            continue
        a,b,c=(K[j] for j in t)
        s=isqrt(a*b+b*c+c*a)
        k=K[i]
        L,H,l,h=(min(L*s,L*(s+1))-h*k,
                 max(H*s,H*(s+1))-l*k,
                 min(l*s,l*(s+1))+L*k,
                 max(h*s,h*(s+1))+H*k)
        if upper:
            if h<0:
                return
        else:
            check(l>0)
    check(not upper)

Q=10**20
def brackets(R,f,p):
    k,w=p
    check(len(f)==2*len(k)+1 and len(k)==len(w))
    out=[]
    for sign in (-1,1):
        K=[Q//R,Q//R,Q]+[a*(10**10+sign*b) for a,b in zip(k,w)]
        for i in range(3,len(K)):
            check(K[i]>0)
            angle_sign(f,K,i,sign>0)
        out.append(K)
    return out

def score(K,f,q,upper):
    def val(k):
        return max(F(0),F(Q*Q,k*k)-F(1,q*q))
    def tree(a,b,c):
        k=a+b+c+2*(isqrt(a*b+b*c+c*a)+(not upper))
        if k>=Q*q:
            return F(0)
        return val(k)+tree(a,b,k)+tree(a,c,k)+tree(b,c,k)
    return sum(map(val,K[3:]))+sum(tree(*(K[i] for i in t)) for t in f)

def diag(lo,hi,x,ring):
    a,b,c,d=ring
    p=(lo[x]+lo[a])*(lo[x]+lo[c])
    q=(hi[x]+hi[b])*(hi[x]+hi[d])
    return p>q

def decimal(a,upper=False):
    u=(a*10**9).__floor__()+upper
    return f'{u//10**9}.{u%10**9:09d}'

def verify(i,case):
    R,q,x,ring,f,hints=case
    graphs=[f,*erase(f,len(hints[0][0])+3,x,ring)]
    bounds=[]
    for j,g in enumerate(graphs):
        L,U=brackets(R,g,hints[j])
        if j==0:
            check(U[x]<Q*q)
            check(L[x]>max(U[:x]+U[x+1:]))
            check(diag(L,U,x,ring[i:]+ring[:i]))
        v=score(U,g,q,False)
        w=score(L,g,q,True)
        check(v<=w)
        bounds.append((v,w))
    old,first,second=bounds
    check(first[1]<old[0] and 2*old[1]<first[0]+second[0])
    print('R',R,'t=1/'+str(q),'P>Q' if i==0 else 'P<Q')
    for name,(v,w) in zip(('old','AC','BD'),bounds):
        print(name,decimal(v),decimal(w,True))
    print('PASS')
if __name__=='__main__':
    for i,case in enumerate(CASES):
        verify(i,case)
