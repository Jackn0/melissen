"""Independent of the block generator, Z3 and the DP. Shares prune.py.
All arithmetic used for rejection is integer or rational.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import isqrt
from prune import view, propose, certified

V = tuple(range(7))
outer = (0, 1, 2)
base = tuple(combinations(outer, 2))
pool = [e for e in combinations(V, 2) if e not in base]
perms = [outer+p for p in permutations(V[3:])]


def canonical(edges):
    return min(tuple(sorted(tuple(sorted((p[i], p[j]))) for i, j in edges)) for p in perms)


def faces(edges):
    adj = [set() for _ in V]
    for i, j in edges:
        adj[i].add(j)
        adj[j].add(i)
    if min(map(len, adj)) < 3:
        return None
    out = []
    for i, j, k in combinations(V, 3):
        if j not in adj[i] or k not in adj[i] or k not in adj[j]:
            continue
        rest = set(V)-{i, j, k}
        reached = {min(rest)}
        for _ in range(3):
            reached |= set().union(*(adj[t] for t in reached)) & rest
        if reached == rest:
            out.append((i, j, k))
    if outer not in out or len(out) != 10:
        return None
    if not all(sum(i in f and j in f for f in out)==2 for i,j in edges):
        return None
    return out[1:]


def run():
    graphs, total = {}, 0
    for chosen in combinations(pool, 12):
        total += 1
        edges = base+chosen
        f = faces(edges)
        if f:
            graphs.setdefault(canonical(edges), f)
    print('edge subsets', total, 'unlabelled interiors', len(graphs))
    # Lower bound on the score of the incenter and the first three corner steps.
    s = 10**12
    a = F(isqrt(10*s*s), s)
    b = F(isqrt(5*s*s), s)
    u, v = (a-1)/(a+1), (b-1)/(b+1)
    score_lower = 1+u*u+v*v+u**4
    assert score_lower > F(14886, 10000)
    inc = canonical(base+((0,3),(1,3),(2,3),(0,4),(1,4),(3,4),
                          (1,5),(2,5),(3,5),(0,6),(1,6),(4,6)))
    assert inc in graphs
    rejected = []
    for key, f in graphs.items():
        if key == inc:
            continue
        hs = [(F(h), F(h)) for h in (3,2,1)]
        fan, _, _, angles = view(f, hs)
        x, y = propose(fan, angles)
        ub = certified(f, hs, x, y)
        if ub is None or ub >= score_lower:
            raise ArithmeticError((key, ub))
        rejected.append(ub)
    print('rejected', len(rejected), 'others via exact rational upper bounds')
    print('max bound rounded up to 1e-8', (max(rejected)*10**8).__ceil__()/10**8)
    assert total == 18564 and len(graphs) == 68
    print('PASS')


if __name__=='__main__':
    run()
