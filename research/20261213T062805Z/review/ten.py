"""Independent census and certificate checks for the n=9,10 decomposition.

No graph modules, exact root modules or numerical libraries are imported.
The polygon recurrence does not need the closed form of Tutte's enumeration.
"""
from functools import lru_cache
from pathlib import Path
from hashlib import sha256
from math import isqrt
import ast
import gzip
import json
import re

ROOT=Path(__file__).resolve().parents[1]
F=ROOT/"four"
A=ROOT/"atlas"


def require(condition,why):
    if not condition:raise ArithmeticError(why)


@lru_cache(None)
def polygon(p,n):
    if p==2:return int(n==0)
    out=sum(polygon(j,i)*polygon(p+1-j,n-i) for j in range(2,p) for i in range(n+1))
    if n:
        out+=polygon(p+1,n-1)
        out-=sum(polygon(3,i)*polygon(p,n-1-i) for i in range(n))
    return out


def multiply(f,g,n):
    return [sum(f[i]*g[j-i] for i in range(j+1)) for j in range(n+1)]


def expect(n):
    counts=[polygon(3,j) for j in range(n+1)]
    rem=counts[:]
    rem[0]-=1
    powers=counts
    step=multiply(counts,counts,n)
    ans=[0]
    for i in range(1,n+1):
        powers=multiply(powers,step,n)
        pi=rem[i]
        ans.append(pi)
        for j in range(i,n+1):
            rem[j]-=pi*powers[j-i]
    require(rem==[0]*(n+1),"not exhausted")
    return counts,ans


def canonical_graph(f,n):
    require(len(f)==2*n+1,"face count")
    vertices=set(range(n+3))
    edge={}
    for a,b,c in f+((0,2,1),):
        require(len({a,b,c})==3 and {a,b,c}<=vertices,"face vertices")
        for x,y,z in ((a,b,c),(b,c,a),(c,a,b)):
            require((x,y) not in edge,"repeated edge")
            edge[x,y]=z
    adj=[set() for _ in vertices]
    for x,y in edge:
        adj[x].add(y)
    for v,link in enumerate(adj):
        require(len(link)>=4,"low degree")
        start=min(link)
        got=set()
        j=start
        while j not in got:
            got.add(j)
            j=edge[v,j]
        require(j==start and got==link,"link disconnected")
    for x,y in edge:
        require(adj[x]&adj[y]=={edge[x,y],edge[y,x]},"separating cycle")
    # Breadth-first edge labels, independently of the DFS convention in cores.py.
    names={0:0,1:1,2:2}
    frontier=[(0,1)]
    out=[]
    visited=set()
    for x,y in frontier:
        if (x,y) in visited:continue
        visited.add((x,y))
        z=edge[x,y]
        names.setdefault(z,len(names))
        out.append(names[z])
        frontier.extend(((x,z),(z,y)))
    require(len(names)==n+3 and len(visited)==len(edge),"disconnected")
    return tuple(out)


def angles(f,n,axis,x,lower):
    # The exterior disk at axis has radius 1. Other outer objects are parallel lines.
    unit=2**36
    require(len(x)==n and min(x)>0,"bad axis vector")
    rows=[[] for _ in x]
    for face in f:
        values=[0 if i<3 and i!=axis else unit if i==axis else x[i-3] for i in face]
        for j,i in enumerate(face):
            if i<3: continue
            a,b,c=values[j],values[j-1],values[j-2]
            if b*c:
                radical=isqrt((a*a+b*b+c*c)<<24)+int(lower)
                term=(a*radical,(b*c)<<12)
            elif b+c: term=(a,b+c)
            else:term=(0,1)
            rows[i-3].append(term)
    for factors in rows:
        real,imag=1,0
        for u,v in factors:
            real,imag=real*u-imag*v,real*v+imag*u
            if imag<0:break
        require(imag<0 if lower else imag>0,"axis angle sign")


def graph_and_axes(n,count):
    marks=set()
    graphs=F/f"core{n}.jsonl.gz"
    axes=F/f"axis{n}.gz"
    with gzip.open(graphs,"rt") as source,gzip.open(axes,"rt") as trace:
        for line in source:
            f=tuple(map(tuple,json.loads(line)))
            key=canonical_graph(f,n)
            require(key not in marks,"duplicate")
            marks.add(key)
            for axis in range(3):
                seq=tuple(map(int,next(trace).split()))
                require(len(seq)==2*n and all(a<=b for a,b in zip(seq,seq[n:])),"axis order")
                angles(f,n,axis,seq[:n],True)
                angles(f,n,axis,seq[n:],False)
        require(trace.read()=="","axis overrun")
    require(len(marks)==count,"bad graph count")
    print("PASS",n,count,"maps, all",3*count,"pairs of strip witnesses",
          "core_sha256",sha256(graphs.read_bytes()).hexdigest(),
          "axis_sha256",sha256(axes.read_bytes()).hexdigest(),flush=True)


def roots(n,size,name,ending):
    rows=(A/name).read_text().splitlines()
    tag,m,k,K,full,start,stop=rows[0].split()
    require((tag,int(m),int(k),int(K),int(full))==("start",n,5,10,size),"root input")
    start,stop=int(start),int(stop)
    endpoint=start
    for row in rows[1:]:
        if row.startswith("progress"):
            endpoint=int(row.split()[1])
        elif row.startswith("done"):
            h=row.split()
            require(list(map(int,h[1:6]))==[n,5,10,start,stop],"unexpected root completion")
            endpoint=stop
        else:raise ArithmeticError(row)
        d=ast.literal_eval(row[row.index("{"):])
        require(d["graphs"]==endpoint-start,"checkpoint interval")
        require(d["graphs"]+d["split"]==sum(d.get(k,0) for k in ["area","width","size","y","outside"]),"box count")
        if endpoint==ending:
            print("PASS",name,"coverage",start,endpoint,"leaf count",d["graphs"]+d["split"],flush=True)
            return start,endpoint
    raise ArithmeticError("no complete range")


def audit():
    allmaps,counts=expect(10)
    print("all rooted maps",allmaps,"primitive",counts,flush=True)
    for n in range(3,11):
        graph_and_axes(n,counts[n])
    for n in range(5,10):
        require(roots(n,counts[n],f"root{n}_10.log",counts[n])==(0,counts[n]),"partial log")
    require(roots(10,counts[10],"root10_10.log",23000)==(0,23000),"first log")
    require(roots(10,counts[10],"root10_10_last.log",counts[10])==(23000,counts[10]),"second log")
    require(roots(10,counts[10],"root10_10.log",counts[10])==(0,counts[10]),"whole log")
    axes=(F/"axis12.log").read_text().splitlines()
    angles=(F/"angle12.log").read_text().splitlines()+(F/"angle12b.log").read_text().splitlines()
    require(len(axes)==len(angles)==8,"log length")
    for n,(ax,an) in enumerate(zip(axes,angles),3):
        require(ax.startswith(f"Core {n}, up to 12, graphs {counts[n]}, leaves "),"L log")
        require(an.startswith(f"angle {n} to 12 "),"W log")
        d=ast.literal_eval(an[an.index("{"):an.index("}")+1])
        require(d['core']==counts[n] and d['passed']==counts[n]+d['split'],"W cover")
    print("PASS L and W inventories through m=10, n=12",flush=True)


if __name__=="__main__":audit()
