"""Independent exact replay of the original atlas trace format.

No atlas modules or compiled code are imported. Regenerate the graph family by
deleting a low-degree vertex in reverse. Use extreme rational half-angles
instead of complex interval products. All metrics use integer arithmetic.
"""
from collections import Counter
from functools import lru_cache
import gzip
import hashlib
from math import isqrt
from pathlib import Path
import sys
from fans import graph_families

ROOT = Path(__file__).resolve().parents[1]
T = 2**26
ANCHOR = 2**40
GRID = 2**78             # inradius units for greedy lower bounds
RAD_GRID = 2**16         # improve the enclosing radicals


def demand(ok, why):
    if not ok:
        raise ArithmeticError(why)


def corners(b, c):
    """Rational coordinates t_A,t_B,t_C; endpoint formulas are decreasing in b,c."""
    num,den = T*T-b*c,T*(b+c)
    return ((min(num,den),den), (b,T), (c,T))


def omitted(b,B,c,C):
    """Closed box disjoint from the sorted angle domain. Match trace skipping."""
    return (B<c or (b-1)*(b+c) >= T*T-b*c or (T+B)*(T+C)<2*T*T)


def analyze(faces, m):
    angle_list = [[] for _ in range(m)]
    edge_sums = [[] for _ in range(3)]
    at_vertex = [None]*3
    for tri in faces:
        walls = [i for i in tri if i < 3]
        disks = [i-3 for i in tri if i >= 3]
        if len(walls) == 2:
            point = 3-sum(walls)
            at_vertex[point] = disks[0]
            angle_list[disks[0]].append(("vertex",point))
        elif walls:
            a,b = disks
            edge_sums[walls[0]].append((a,b))
            angle_list[a].append(("side",b))
            angle_list[b].append(("side",a))
        else:
            for a in disks:
                angle_list[a].append(("triple", *(i for i in disks if i != a)))
    demand(None not in at_vertex, "missing outer corner")
    return angle_list, edge_sums, at_vertex


def angle_check(angles, anchor, x, z, lower):
    """lower requires D(X)>pi; round the argument of each factor DOWN."""
    demand(x[anchor] == ANCHOR and min(x)>0, "invalid radius")
    for i, terms in enumerate(angles):
        if i == anchor:
            continue
        real, imag = 1,0
        xi = x[i]
        for tag, j, *k in terms:
            if tag == "vertex":
                num, den = z[j]
                demand(j in (1,2), "anchor corner at an unanchored disk")
                a,b = den*den-num*num,2*den*num
            elif tag == "side":
                a,b = xi,x[j]
            else:
                a = xi*(isqrt((xi*xi+x[j]**2+x[k[0]]**2)*RAD_GRID**2)+int(lower))
                b = x[j]*x[k[0]]*RAD_GRID
            demand(a >=0 and b>=0 and a+b>0, "bad quadrant")
            # Exact products of *one* chosen extreme argument per term.
            real,imag = real*a-imag*b, real*b+imag*a
            if imag<0:
                demand(lower, "upper angle crossed pi")
                break
        if lower:
            demand(imag < 0, "lower angle did not cross pi")
        else:
            demand(imag > 0, "non-strict upper angle")
    return True


def inradius_lower(xs, ys, upper, corners_at, links):
    low = [sum(xs[a]*xs[b] for a,b in path) for path in links]
    high = [sum(ys[a]*ys[b] for a,b in path) for path in links]
    R = max(xs)**2
    for j,(p,q) in enumerate(upper):
        if p>0:
            val = sum(low)-low[j]-high[j]
            val = max(val,0)
            R = max(R,xs[corners_at[j]]**2+val*(q*q-p*p)//(2*p*q))
    return R


def candidate(data, upper):
    """Wedge payload is a pair (r, ratio), otherwise a tuple of radii."""
    if isinstance(data[-1],tuple):
        r,(p,q) = data
        num,den = r*p*p,q*q
    elif min(data) == 0:
        return 0
    else:
        if len(data)==2:
            a,b = data
            num,base = a*b,a+b
            rad = num
        else:
            a,b,c = data
            num,base = a*b*c,a*b+b*c+c*a
            rad = num*(a+b+c)
        root = isqrt(rad*RAD_GRID**2)
        den = base*RAD_GRID+2*(root+int(not upper))
        num *= RAD_GRID
    return -((-num)//den) if upper else num//den


def rank(gaps, count, upper):
    """A list rather than a heap, with an explicit payload for each gap kind."""
    heads = [(candidate(g,upper),g) for g in gaps]
    out = []
    for step in range(count):
        j = max(range(len(heads)),key=lambda i:heads[i][0])
        r,g = heads.pop(j)
        out.append(r)
        if step+1 == count:
            break
        if isinstance(g[-1],tuple):
            a,z = g
            new = [(r,z),(a,r),(a,r)]
        elif len(g)==2:
            a,b = g
            new = [(a,r),(b,r),(a,b,r)]
        else:
            a,b,c = g
            new = [(a,b,r),(a,c,r),(b,c,r)]
        for gap in new:
            child = candidate(gap,upper)
            demand(child<=r, "rounded rank inversion")
            heads.append((child,gap))
    return out


@lru_cache(maxsize=20000)
def greedy(n,lower):
    return [GRID]+rank([(GRID,z) for z in lower],n-1,False)


def competitors(faces, radii, z, extra):
    if extra <= 0:
        return list(radii)
    roots = []
    for f in faces:
        ids = [i for i in f if i>=3]
        p = tuple(radii[i-3] for i in ids)
        if len(p)==1:
            roots.append((p[0],z[3-sum(f)+ids[0]]))
        else:
            roots.append(p)
    return list(radii)+rank(roots,extra,True)


def solve(n,m,faces,stream):
    angles,links,at = analyze(faces,m)
    @lru_cache(maxsize=24000)
    def checks(x,z,lower):
        return angle_check(angles,at[0],x,z,lower)

    nodes = [(2*T//5,T,0,T)]
    kinds = Counter()
    while nodes:
        b,B,c,C = nodes.pop()
        demand(0<=b<B<=T and 0<=c<C<=T, "box width failure")
        if omitted(b,B,c,C):
            kinds['outside'] += 1
            continue
        line = stream.readline().strip()
        demand(len(line)>0, "premature EOF")
        if line == b'S':
            kinds['split'] += 1
            if C-c>B-b:
                cut = (C+c)//2
                nodes.extend(((b,B,cut,C),(b,B,c,cut)))
            else:
                cut = (B+b)//2
                nodes.extend(((cut,B,c,C),(b,cut,c,C)))
            continue
        lower = (corners(B,C)[0],(b,T),(c,T))
        upper = (corners(b,c)[0],(B,T),(C,T))
        seq = greedy(n,lower)
        if line == b'P':
            demand(seq[-1] * 100 >= 64 * GRID, "prefix failure")
            kinds['prefix'] += 1
            continue
        vals = tuple(map(int,line.split()))
        demand(len(vals)==2*m,"wrong witness dimension")
        x,y = vals[:m],vals[m:]
        demand(all(i<=j for i,j in zip(x,y)), "reversed witness")
        checks(x,lower,True)
        checks(y,upper,False)
        R = inradius_lower(x,y,upper,at,links)
        V = competitors(faces, [a*a for a in y], upper, n-m)
        demand(len(V)==n,"incorrect list length")
        if GRID*min(V) <= R*seq[-1]:
            kinds['minimum'] += 1
        elif GRID*GRID*sum(a*a for a in V) < R*R*sum(a*a for a in seq):
            kinds['total'] += 1
        else:
            raise ArithmeticError(("inconclusive", n,m,(b,B,c,C),faces))
    checks.cache_clear()
    demand(sum(kinds.values())==1+2*kinds["split"],"broken binary cover")
    return kinds


def run(n, groups):
    filename = ROOT/"atlas"/f"{n}.trace.gz"
    digest = hashlib.sha256()
    with filename.open("rb") as f:
        for block in iter(lambda:f.read(1024*512),b""):
            digest.update(block)
    counts = Counter()
    total = 0
    with gzip.open(filename,"rb") as stream:
        for m in range(3,n+1):
            for face_set in groups[m]:
                counts.update(solve(n,m,face_set,stream))
                total += 1
        demand(stream.read()==b"", "unexpected trailing data")
    print("PASS",n,"trunks",total,"sha256",digest.hexdigest(),"counts",dict(counts),flush=True)


if __name__ == "__main__":
    ns = list(map(int,sys.argv[1:] or [3,4,5,6]))
    groups = graph_families(max(ns),verbose=True)
    for n in ns:
        run(n,groups)
