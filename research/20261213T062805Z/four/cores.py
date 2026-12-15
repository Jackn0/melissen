"""Generate irreducible triangulations by splitting a vertex and rerooting.
No completeness assumption about the split operation is needed.  The output
is checked against the coefficient identity derived from Tutte's enumeration.
"""
from math import factorial
from functools import lru_cache
from pathlib import Path
import sys,json,gzip

@lru_cache(None)
def T(k):
    return 2*factorial(4*k+1)//(factorial(k+1)*factorial(3*k+2))

@lru_cache(None)
def coeff(n,k):
    if not k:return int(n==0)
    return sum(T(i)*coeff(n-i,k-1) for i in range(n+1))

@lru_cache(None)
def primitive(n):
    return T(n)-sum(primitive(i)*coeff(n-i,2*i+1) for i in range(1,n))

def attach(D,a,b,c):
    D[a,b]=c
    D[b,c]=a
    D[c,a]=b

def darts(f):
    D={}
    for a,b,c in f:attach(D,a,b,c)
    if len(D)!=3*len(f) or any((b,a) not in D for a,b in D):
        raise ValueError('oriented edges')
    return D

def canonical(D,a=0,b=1):
    c=D[b,a]
    names={a:0,b:1,c:2}
    visited={(b,a),(a,c),(c,b)}
    pending=[(a,b)]
    ans=[]
    while pending:
        v,w=pending.pop()
        if (v,w) in visited:continue
        z=D[v,w]
        visited.update(((v,w),(w,z),(z,v)))
        names.setdefault(z,len(names))
        ans.append((names[v],names[w],names[z]))
        pending.extend(((z,w),(v,z)))
    if len(visited)!=len(D):raise ValueError("dual disconnected")
    return tuple(ans)

def split(f,n):
    # n is the target number of internal vertices.
    D=darts(f+((0,2,1),))
    order=[1]
    while D[0,order[-1]]!=1:order.append(D[0,order[-1]])
    v=n+2
    for cut in range(2,len(order)-1):
        # In a primitive map, only consecutive neighbors of 0 are joined.
        # We retain a separate explicit check on the candidate.
        x=order[cut]
        E=D.copy()
        for i in range(cut):
            a,b=order[i:i+2]
            del E[0,a],E[b,0]
            attach(E,v,a,b)
        attach(E,0,1,v)
        attach(E,0,v,x)
        if len(E)!=6*n+6:raise ValueError("incorrect size")
        neighbor=[set() for _ in range(n+3)]
        for a,b in E:neighbor[a].add(b)
        if all(len(neighbor[i]&neighbor[j])==2 for i,j in E):
            yield E

def next_level(prev,n):
    seen=set()
    for f in prev:
        for E in split(f,n):
            if canonical(E) in seen:continue
            for D in (E,{(b,a):c for (a,b),c in E.items()}):
                for a,b in D:
                    seen.add(canonical(D,a,b))
    return seen

def levels(last):
    seed=((0,1,3),(0,3,4),(0,4,2),(2,4,5),(2,5,1),(1,5,3),(3,5,4))
    graphs={seed}
    for n in range(3,last+1):
        if n>3:graphs=next_level(graphs,n)
        if len(graphs)!=primitive(n):
            raise ValueError((n,len(graphs),primitive(n)))
        yield n,graphs

def output(n,graphs):
    here=Path(__file__).resolve().parent
    baseline=here.parent/'search'/f'core{n}.jsonl'
    if baseline.exists():
        prev={tuple(map(tuple,json.loads(r))) for r in baseline.read_text().splitlines()}
        if len(prev)!=len(graphs) or prev!=graphs:raise ValueError(("independent lists differ",n))
    order=sorted(graphs)
    with gzip.open(here/f'core{n}.jsonl.gz','wt',compresslevel=2) as h:
        for f in order:print(json.dumps(f,separators=(',',':')),file=h)

def read(n):
    with gzip.open(Path(__file__).resolve().parent/f'core{n}.jsonl.gz','rt') as file:
        return [json.loads(row) for row in file]

if __name__=='__main__':
    for n,g in levels(int(sys.argv[1])):
        output(n,g)
        print(n,len(g),flush=True)
