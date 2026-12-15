"""Exact counterexample to one flip followed by arbitrary recursive redistribution.

This does not allow detaching all decorations *before* the flip.
No floating-point arithmetic is involved. The two integer witnesses may be
guessed numerically, but acceptance uses review/verify_atlas.py only.
"""
from fractions import Fraction
from itertools import permutations
from collections import Counter
from math import isqrt
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from fans import index, normalize
from verify_atlas import analyze, angle_check, inradius_lower, competitors, demand

F = ((0,1,3),(0,3,4),(0,4,5),(0,5,6),(0,6,7),(0,7,2),(2,7,6),
     (2,6,8),(2,8,9),(2,9,10),(2,10,1),(1,10,9),(1,9,11),
     (1,11,4),(1,4,3),(4,11,9),(4,9,6),(4,6,5),(6,9,8))

W = {
    5: (((0,1,3),(0,3,4),(0,4,5),(0,5,2),(2,5,6),(2,6,1),(1,6,7),
         (1,7,3),(3,7,4),(4,7,5),(5,7,6)),
        (891274855010,806511997618,1228022099676,1099511627776,988693819086),
        (891275515374,806512553484,1228022698057,1099511627776,988694344813)),
    4: (((0,1,3),(0,3,4),(0,4,2),(2,4,5),(2,5,1),(1,5,6),(1,6,3),
         (3,6,4),(4,6,5)),
        (1099511343220,1346194399897,1099511627776,910696042945),
        (1099511912333,1346194930533,1099511627776,910696391772))
}


def orbit(f):
    for p in permutations(range(3)):
        reverse=(p[1]-p[0])%3==2
        faces=[]
        for row in f:
            a,b,c=(i if i>=3 else p[i] for i in row)
            faces.append((b,a,c) if reverse else (a,b,c))
        yield normalize(faces)


def peel(f):
    f=list(f)
    while True:
        deg=Counter(i for row in f for i in row if i>=3)
        leaves=[i for i,d in deg.items() if d==3]
        if not leaves: return normalize(f)
        v=leaves[0]
        edges=index(f)
        a=next(j for i,j in edges if i==v)
        b=edges[v,a]
        c=edges[v,b]
        demand(edges[v,c]==a, "invalid star")
        f=[row for row in f if v not in row]+[(a,b,c)]


def flips(f):
    edges=index(f)
    for (a,b),c in edges.items():
        if a>b or b<3: continue
        e=edges[b,a]
        if (c,e) in edges or (e,c) in edges: continue
        new=[row for row in f if a not in row or b not in row]
        demand(len(new)==len(f)-2, "edge incidence")
        yield (a,b),normalize(new+[(c,a,e),(e,b,c)])


def certify(m,f,x,y,count):
    # t=1/sqrt(3); bound all three coordinates simultaneously.
    q=10**24
    z=isqrt(q*q//3)
    lo=((z,q),)*3
    hi=((z+1,q),)*3
    angles,links,at=analyze(f,m)
    demand(len(x)==len(y)==m and all(i<=j for i,j in zip(x,y)), "improper box")
    angle_check(angles,at[0],x,lo,True)
    angle_check(angles,at[0],y,hi,False)
    R=inradius_lower(x,y,hi,at,links)
    upper=competitors(f,[i*i for i in y],hi,count-m)
    return Fraction(sum(r*r for r in upper),R*R)


def printed(x,up=False):
    k=10**9
    t=-((-x.numerator*k)//x.denominator) if up else x.numerator*k//x.denominator
    return f"{t//k}.{t%k:09d}"


def run():
    # Verify the stated topology of the initial configuration.
    leaves=Counter(i for row in F for i in row if i>=3)
    demand({i for i,d in leaves.items() if d==3}=={3,5,7,8,10,11},"wrong leaves")
    core={4,6,9}
    remaining=[set(row) for row in F if set(row)<=core|{0,1,2}]
    demand(remaining==[core], "central face must be empty")
    m=peel(F)
    demand(len(m)==7 and all(sum(i in a for a in m)==4 for i in (3,4,5)),
           "not the octahedral core")
    seen=Counter()
    upper={}
    for edge,g in flips(F):
        h=peel(g)
        k=(len(h)-1)//2
        demand(k in W and h in set(orbit(W[k][0])), "unexpected reduced neighbor")
        seen[k]+=1
        if k not in upper:
            upper[k]=certify(k,*W[k],9)
    demand(seen=={4:3,5:6}, "flip count")
    q=10**24
    root=isqrt(3*q*q)
    a0=(3-Fraction(root+1,q))/2
    a1=(3-Fraction(root,q))/2
    score=lambda a:3*a*a*(1+Fraction(1,9)+Fraction(1,16))
    low=score(a0)
    high=score(a1)
    greedy=Fraction(4,3)+5*(1-Fraction(root+1,2*q))**2
    print("original",printed(low),"< S <",printed(high,True))
    for k in sorted(upper):
        print("flips",seen[k],"reduced size",k,"post-redistribution S <=",printed(upper[k],True))
    print("greedy S >=",printed(greedy))
    demand(max(upper.values())<low<high<greedy,"failed strict comparison")
    demand(low-max(upper.values())>Fraction(11,1000),"weak margin")
    print("PASS all 9 flips strictly worse even with subsequent recursive redistribution")


if __name__=='__main__':run()
