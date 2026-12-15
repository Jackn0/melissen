"""Independent exhaustive incidence audit for 4 disks and 3 named wall vertices.

No flip connectivity assumption or external graph library. Every triangulation
appears, since we scan every possible edge set and all compatible faces.
The matching constructive lower bound is proved in FOUR.md.
"""
from collections import Counter
from itertools import combinations, permutations

walls=(0,1,2)
disks=(3,4,5,6)
nodes=walls+disks
outer=frozenset(combinations(walls,2))
extras=sorted(set(combinations(nodes,2))-outer)

def complexes(E):
    if min(sum(i in e for e in E) for i in nodes)<3:
        return
    faces={f:frozenset(combinations(f,2)) for f in combinations(nodes,3)
           if f!=walls and all(e in E for e in combinations(f,2))}
    avail={e:frozenset(f for f in faces if e in faces[f]) for e in E}
    need={e:2-int(e in outer) for e in E}
    if any(len(avail[e])<need[e] for e in E):
        return
    def links_ok(selected):
        for i in nodes:
            link=[set(f)-{i} for f in selected if i in f]
            reached=link[0].copy()
            for _ in link:
                for av in link:
                    if reached & av:
                        reached.update(av)
            if not all(av<=reached for av in link):
                return False
        return True
    def search(unused,selected):
        if len(selected)==10:
            if not any(need.values()) and links_ok(selected):
                yield tuple(sorted(selected))
            return
        e=min((e for e in E if need[e]),key=lambda e:len(avail[e]&unused)-need[e])
        choices=avail[e]&unused
        # Fulfilling this entire edge avoids checking many face permutations.
        for fill in combinations(sorted(choices),need[e]):
            for f in fill:
                for a in faces[f]: need[a]-=1
            if min(need.values())>=0:
                yield from search(unused-choices,selected+fill)
            for f in fill:
                for a in faces[f]: need[a]+=1
    yield from search(frozenset(faces),(walls,))

def canonical(F,wall_order=walls):
    def mapped(s):
        return tuple(sorted(tuple(sorted(s[x] for x in f)) for f in F))
    return min(mapped(wall_order+p) for p in permutations(disks))

def peel(F):
    left=set(disks)
    while left:
        v=next((v for v in sorted(left) if sum(v in f for f in F)==3),None)
        if v is None: break
        link=tuple(sorted(set(x for f in F if v in f for x in f if x!=v)))
        assert len(link)==3
        F=tuple(f for f in F if v not in f)+(link,)
        left.remove(v)
    return len(left)

def classify(F):
    n=peel(F)
    if n==0: return "recursive"
    if n==3:
        added,=(x for x in disks if sum(x in f for f in F)==3)
        boundary=set(x for f in F if added in f for x in f if x in walls)
        return ("M center","M side","M corner")[len(boundary)]
    assert n==4
    if any(sum(i in f for f in F)==3 for i in walls): return "W"
    return "P"

if __name__=="__main__":
    seen=set()
    count=0
    for bare in combinations(extras,12):
        for F in complexes(outer.union(bare)):
            count+=1
            seen.add(canonical(F))
    classes=Counter(classify(f) for f in seen)
    print("Edge sets checked: 18564")
    print("Labelled incidences:",count)
    print("Fixed-wall incidences:",len(seen))
    print("Types:",dict(sorted(classes.items())))
    assert count==68*24 and len(seen)==68
    assert classes==Counter({"recursive":55,"M corner":3,"M side":3,"M center":1,"W":3,"P":3})
    reps={min(canonical(f,q) for q in permutations(walls)) for f in seen if peel(f)}
    assert len(reps)==5
    for f in sorted(reps):
        print(classify(f),f)
