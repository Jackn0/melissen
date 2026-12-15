"""Redundant finite checks, independent of the generators, using Python integers and fractions.
This is an additional diagnostic. The proof of the real inequalities is in Lean.
Run 'python3 -B tools/crosscheck.py' from the project root.
"""
from pathlib import Path
from fractions import Fraction as F
from functools import lru_cache
from itertools import chain
from collections import Counter
import gzip, json, re, sys

if not __debug__:
    sys.exit('Assertions are required. Unset PYTHONOPTIMIZE and do not use -O.')
D = 4096
S = 2**26
base = Path(__file__).resolve().parent.parent
certs = base/'certs'

def edge(a,b):
    assert a != b
    return (a,b) if a<b else (b,a)

def mask(edges):
    return sum(2**(b*16+a) for a,b in edges)

def frontier(n,folder):
    # Enumerate *sets* of unordered edges, without relying on the integer
    # masks for the search or using an isomorphism/canonicalization library.
    levels = [set() for _ in range(2*n+1)]
    for k in range(n+1):
        row = (2, *range(3,3+k), 1)
        edges = {edge(a,b) for a,b in zip(row,row[1:])}
        edges.update((0,b) for b in row[1:-1])
        levels[2*n-k].add((k,row,frozenset(edges)))
    count = 0
    for j in reversed(range(len(levels))):
        count += len(levels[j])
        rows = {(k,row[1:-1],mask(t)) for k,row,t in levels[j]}
        expected = (folder/f'Data{j}.lean').read_text()
        def read(m):
            k,rr,bits = m
            return int(k),tuple(json.loads(rr)),int(bits)
        actual = list(map(read, re.findall(r'\.leaf ⟨(\d+),(\[[\d,]*\]),(\d+)⟩',expected)))
        assert len(actual)==len(rows)==len(levels[j]) and rows==set(actual)
        for k,row,t in levels[j]:
            assert 2*(n-k)+len(row)-2 == j
            assert len(t) == 3*k+1-(len(row)-2)
            if k<n:
                for i in range(1,len(row)):
                    nxt = k+3
                    added = {edge(row[i-1],nxt),edge(row[i],nxt)}
                    levels[j-1].add((k+1,row[:i]+(nxt,)+row[i:],t|added))
            for i in range(1,len(row)-1):
                joined = edge(row[i-1],row[i+1])
                if joined not in t:
                    levels[j-1].add((k,row[:i]+row[i+1:],t|{joined}))
        if j:
            levels[j].clear()
    terminal = sorted((mask(t),t) for k,row,t in levels[0])
    assert [[n,[],m] for m,t in terminal] == json.loads((certs/f'table{n}.json').read_text())
    return count,terminal

def coverage(n,folder,catalogue,terminal):
    plans = {}
    for f in folder.glob('Check*.lean'):
        for ix,body in re.findall(r'def plan(\d+) : Guide := ([^\n]+)',f.read_text()):
            assert int(ix) not in plans
            plans[int(ix)] = re.findall(r'\.hint (\d+) (\[[\d,]*\])',body)
    reached=set()
    hints=list(chain.from_iterable(plans[k] for k in range(len(plans))))
    assert len(hints)==len(terminal)
    for (num,p),(_,end) in zip(hints,terminal):
        idx=int(num)
        assert 0<=idx<len(catalogue)
        perm=json.loads(p)
        assert sorted(perm)==list(range(n))
        rename=[0,1,2]+[3+i for i in perm]
        required={edge(rename[i],rename[j]) for i,j in catalogue[idx][0]}
        assert end == required|{(1,2)} and len(required)==3*n
        reached.add(idx)
    assert reached==set(range(len(catalogue)))

def symbolic(n,g,plan):
    counts,labels=plan
    assert len(labels)==n and len(counts)==3
    trunk=[['root']]+[['stem',i,j] for i,z in enumerate(counts) for j in range(z)]
    assert sorted(x for x in labels if x[0]!='pad')==sorted(trunk)
    def walls(a):
        if a[0]=='root':return {0,1,2}
        if a[0]=='stem':return {0,1,2}-{a[1]}
        assert a[0]=='pad' and 0<=a[1]<3 and a[2]>=0
        return {(1+a[1]+int(a[3]))%3}
    def near(a,b):
        if a[0]=='root':return False
        i,j=a[1:3]
        parent=['root'] if j==0 else ['stem',i,j-1]
        if b==parent:return True
        return a[0]=='pad' and (b==a or b==['stem',i,j])
    for i,j in g:
        a=labels[j-3]
        if i<3:assert i in walls(a)
        else:
            b=labels[i-3]
            assert near(a,b) or near(b,a)

def product(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):
            out[i+j]+=u*v
    return out
@lru_cache(None)
def wall(l,h,sign):
    # Along an edge use t=(l+hX)/(D+DX), X >= 0, to check all coefficients.
    # Build H=(1+t²)², M=1-6t²+t⁴, N=±4t(1-t²) by convolution.
    def term(k):
        z=[1]
        for i in range(4):
            z=product(z,[l,h] if i<k else [D,D])
        return z
    return [(a+2*c+e, a-6*c+e, sign*4*(b-d)) for a,b,c,d,e
            in zip(*(term(k) for k in range(5)))]

@lru_cache(None)
def bound(box,budget):
    # Directly evaluate a supporting affine function with Fractions.
    l,h,d,e=box
    a,b,c,k=budget
    u,v=F((l+h)//2,D),F((d+e)//2,D)
    z=(1-u*v)/(u+v)
    w=F(int(D*z),D)
    def power(point,x,m):
        return sum(point**p+p*point**(p-1)*(x-point) for p in range(4,4*m+1,4))
    def corner(x,y):
        x,y=F(x,D),F(y,D)
        Z=z-((1+v*v)*(x-u)+(1+u*u)*(y-v))/(u+v)**2
        return 1+power(u,x,a)+power(v,y,b)+power(w,Z,c)+k*F(l,D+l)**4
    return [corner(x,y) for y in (d,e) for x in (l,h)]

def visit(n,g,node,box,stats,depth):
    stats['max_depth']=max(stats['max_depth'],depth)
    l,h,d,e=box
    if node is None:
        assert d>h or e*(e+2*h)<D*D
        stats['excluded']+=1
        return
    if len(node)==3:
        axis,left,right=node
        assert axis in [0,1]
        m=2*axis
        cut=(box[m]+box[m+1])//2
        L=list(box);R=list(box)
        L[m+1]=R[m]=cut
        visit(n,g,left,tuple(L),stats,depth+1)
        visit(n,g,right,tuple(R),stats,depth+1)
        return
    q,pts=node
    assert len(q)==4 and min(q)>=0 and sum(q)==n-1 and len(pts)==4
    stats['leaves']+=1
    for data,upper in zip(pts,bound(box,tuple(q))):
        assert len(data)==n and all(r>=0 for r,x,y in data)
        assert F(sum(r*r for r,x,y in data),S*S)<=upper
        stats['area']+=1
    for i,j in g:
        if i>=3:
            for data in pts:
                r,x,y=data[i-3]; t,u,v=data[j-3]
                assert (x-u)**2+(y-v)**2<=(r+t)**2
                stats['pair']+=1
        elif not i:
            for data in pts:
                r,x,_=data[j-3]
                assert x+r>=S
                stats['base']+=1
        else:
            weights=wall(l,h,1) if i==1 else wall(d,e,-1)
            for ends in ([(0,1),(2,3)] if i==1 else [(0,2),(1,3)]):
                a,b=([r-S,x,y] for r,x,y in (pts[z][j-3] for z in ends))
                factors=[product(col,[aa,bb]) for col,aa,bb in zip(zip(*weights),a,b)]
                assert all(sum(c)>=0 for c in zip(*factors))
                stats['wall_coeff']+=6

def main(n):
    folder=base/'Six'/f'Tab{n}'
    states,ends=frontier(n,folder)
    catalogue=json.loads((certs/f'catalog{n}.json').read_text())
    coverage(n,folder,catalogue,ends)
    stats=Counter()
    print(f'N={n} states={states} terminal={len(ends)} graphs={len(catalogue)}',flush=True)
    for idx,(g,plan) in enumerate(catalogue):
        assert len(g)==3*n and all(0<=i<j<n+3 and j>=3 for i,j in g)
        if plan:
            symbolic(n,g,plan)
            stats['symbolic']+=1
        else:
            stats['trees']+=1
            with gzip.open(certs/f'n{n}'/f'{idx}.json.gz','rt') as f:
                visit(n,g,json.load(f),(2048,4096,1536,4096),stats,0)
    print(' '.join(f'{k}={v}' for k,v in sorted(stats.items())),flush=True)

if __name__=='__main__':
    for n in [5,6]:main(n)
    print('PASS redundant finite checks')

