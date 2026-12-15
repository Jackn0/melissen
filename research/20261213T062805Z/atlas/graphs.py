"""All rooted simple plane triangulations. "trunks" filters disk degrees,
while "cores" filters separating 3-cycles.
No planar graph library. Disk labels assigned by deterministic face traversal.
"""
from math import factorial
from itertools import permutations
from collections import deque

def orientation(faces):
    d={}
    for a,b,c in faces:
        d[a,b]=c
        d[b,c]=a
        d[c,a]=b
    if len(d)!=3*len(faces):raise ValueError("duplicate oriented edge")
    return d

def canonical(d):
    names = {0:0, 1:1, 2:2}
    todo, seen, out = [(0,1)], set(), []
    while todo:
        a,b = todo.pop()
        if (a,b) in seen or (a,b) not in d:continue
        c = d[a,b]
        seen.update(((a,b), (b,c), (c,a)))
        names.setdefault(c, len(names))
        out.append((names[a], names[b], names[c]))
        todo.extend(((c,b), (a,c)))
    if len(seen)!=len(d):raise ValueError("disconnected")
    return tuple(out)

def graphs(n):
    start = [(0,1,2)]
    for x in range(3,n+3):
        a,b,c = start.pop()
        start.extend([(a,b,x), (b,c,x), (c,a,x)])
    first = canonical(orientation(start))
    queue, seen = deque([first]), {first}
    while queue:
        f = queue.popleft()
        yield f
        D = orientation(f)
        for (a,b),c in D.items():
            if a>b or b<3:continue
            e = D[b,a]
            if (c,e) in D or (e,c) in D:continue
            d = D.copy()
            del d[a,b], d[b,a]
            d.update(orientation([(c,a,e), (e,b,c)]))
            g = canonical(d)
            if g not in seen:
                seen.add(g)
                queue.append(g)
    expected=2*factorial(4*n+1)//(factorial(n+1)*factorial(3*n+2))
    if len(seen)!=expected:raise ValueError("incorrect count")

def prim(faces,n):
    d=orientation(faces)
    adj=[set() for _ in range(n+3)]
    for a,b in d:
        adj[a].add(b)
        adj[b].add(a)
    return all(len(adj[a]&adj[b])==2 for a,b in d)

def cores(n):
    return sorted(f for f in graphs(n) if prim(f,n))

def orbit(faces):
    images=set()
    for p in permutations(range(3)):
        reverse = (p[1]-p[0])%3==2
        named=[]
        for f in faces:
            a,b,c=(p[i] if i<3 else i for i in f)
            named.append((b,a,c) if reverse else (a,b,c))
        images.add(canonical(orientation(named)))
    return images

if __name__=='__main__':
    import sys
    for n in range(3,int(sys.argv[1])+1):
        g=cores(n)
        nreps=sum(min(orbit(f))==f for f in g)
        print(n,len(g),nreps,flush=True)

def trunks(n):
    return sorted(f for f in graphs(n)
                  if all(sum(i in a for a in f)>3 for i in range(3,n+3)))
