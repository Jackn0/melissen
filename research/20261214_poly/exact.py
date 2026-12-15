"""Exact search in full triangulations with a budget for blocks larger than B.
The theorem concerns a bit-complexity implementation, not Z3 timing.
The prototype requires Python 3 and z3-solver.
core_maps.py is a local excerpt of ../20261213T062805Z/four/cores.py.
"""
from fractions import Fraction
from itertools import combinations
from dataclasses import dataclass
from bisect import bisect_left
from collections import Counter
import atexit
import gc
import argparse
import json
import sys

import z3 as z
from z3.z3num import Numeral as Q
from core_maps import levels, darts
from prune import upper

ZERO, ONE = Q(0), Q(1)
@atexit.register
def release_globals():
    # Keep the Z3 context alive while its last algebraic objects are freed.
    global ZERO, ONE
    ZERO = ONE = None
    gc.collect()


SINGLE = ((0, 1, 3), (1, 2, 3), (2, 0, 3))


def require(condition, label):
    if not condition:
        raise ArithmeticError(label)


def root(v):
    return v.root(2)


def square(x):
    return x*x


def expr(v):
    if v.is_rational():
        return z.RealVal(v.as_fraction())
    return z.AlgebraicNumRef(v.as_ast(), v.ctx)


def solve(constraints, unknowns):
    s = z.SolverFor('QF_NRA')
    s.add(*constraints)
    verdict = s.check()
    if verdict == z.unsat:
        return None
    if verdict != z.sat:
        raise RuntimeError('incomplete algebraic solve: ' + s.reason_unknown())
    model = s.model()
    return tuple(Q(model.eval(x)) for x in unknowns)


@dataclass(frozen=True)
class Wall:
    x: Q
    y: Q
    h: Q

    def dist(self, x, y):
        return self.x*x + self.y*y - self.h


@dataclass(frozen=True)
class Disk:
    x: Q
    y: Q
    r: Q


def gap(a, b):
    if isinstance(a, Wall):
        return a.dist(b.x, b.y) - b.r
    if isinstance(b, Wall):
        return gap(b, a)
    return square(a.x-b.x)+square(a.y-b.y)-square(a.r+b.r)


def vertex(a, b):
    det = a.x*b.y-a.y*b.x
    return ((a.h*b.y-a.y*b.h)/det, (a.x*b.h-a.h*b.x)/det)


def triangle(coords):
    p = [(Q(str(Fraction(i))), Q(str(Fraction(j)))) for i, j in coords]
    a, b, c = p
    det = (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    if det == 0:
        raise ValueError('degenerate triangle')
    if det < 0:
        p.reverse()
        det = 0-det
    walls, perim = [], ZERO
    for (x, y), (u, v) in zip(p, p[1:]+p[:1]):
        length = root(square(x-u)+square(y-v))
        i, j = (y-v)/length, (u-x)/length
        walls.append(Wall(i, j, i*x+j*y))
        perim += length
    return tuple(walls), det/perim


def sine(a, b):
    return root((1+a.x*b.x+a.y*b.y)/2)


def octa_triangle(walls, R):
    # x_i is sqrt(r_i / R) at the corner made by walls i and i+1.
    sn = [sine(walls[i], walls[(i+1)%3]) for i in range(3)]
    h = [root(1-u*u)/u for u in sn]
    if h[0] == h[1] == h[2]:
        return (R*h[0]/(1+h[0]),)*3
    xs = z.Reals('u v w')
    eq = []
    for i, x in enumerate(xs):
        y = xs[i-1]
        a, b = expr(h[i]), expr(h[i-1])
        eq.extend((x > 0, x < 1, a*x*x+b*y*y+2*x*y == a+b))
    sol = solve(eq, xs)
    if sol is None:
        return None
    return tuple(R*square(sol[i]) for i in (0, 2, 1))


def general(kind, walls, f):
    """Solve contact/noncontact constraints for one normalized template."""
    m = (len(f)-1)//2
    D = darts(f+((0, 2, 1),))
    if kind == 'T':
        bd = [(expr(w.x), expr(w.y), expr(w.h)) for w in walls]
    elif kind == 'W':
        s = sine(*walls)
        c = root(1-s*s)
        bd = [(expr(s), expr(0-c), 0), (expr(s), expr(c), 0), (expr(1/s), 0, 1)]
    else:
        bd = [(0, 1, -1), (0, -1, -1), (0, 0, 1)]
    q = [z.Reals('x%d y%d r%d' % (i, i, i)) for i in range(m)]
    cond = []
    for i, (x, y, r) in enumerate(q):
        cond.append(r > 0)
        if kind == 'L':
            cond.append(x > 0)
        if kind == 'W':
            cond.append(x < expr(1/s-s))
        for j, (u, v, t) in enumerate(bd+q[:i]):
            g = u*x+v*y-t-r if j < len(walls) else (x-u)**2+(y-v)**2-(t+r)**2
            cond.append(g == 0 if (j, i+3) in D else g > 0)
    sol = solve(cond, [v for row in q for v in row])
    if sol is None:
        return None
    return tuple(sol[i:i+3] for i in range(0, len(sol), 3))


def template(kind, walls, R, f):
    m = (len(f)-1)//2
    if m == 1:
        if kind == 'T':
            return (R,)
        if kind == 'W':
            s = sine(*walls)
            return ((1-s)/(1+s),)
        return ((Q(2), ZERO, ONE),)
    if m == 3:
        if kind == 'T':
            return octa_triangle(walls, R)
        if kind == 'W':
            s = sine(*walls)
            c = root(1-s*s)
            h = c/s
            x = (root(1+c)-s)/(1+c)
            t = h-2*x
            y = (root(x*x+h*t)-x)/h
            return (y*y, x*x, x*x)
        d = root(Q(2))
        return ((2*d, ZERO, ONE), (d, (0-ONE)/2, ONE/2), (d, ONE/2, ONE/2))
    data = general(kind, walls, f)
    if kind == 'L' or data is None:
        return data
    return tuple(row[2] for row in data)


def radii(kind, boundary, table):
    if kind == 'T':
        return table
    if kind == 'W':
        return tuple(r/boundary[2] for r in table)
    a, b, c = (ZERO if isinstance(x, Wall) else x for x in boundary)
    H = 4/(a+b)
    u, v = (0-H)*root(a*b+b*c+c*a)/2, (a-b)/(a+b)
    return tuple(H*r/(square(x-u)+square(y-v)-r*r) for x, y, r in table)


def rotate(b):
    # Only rotate. In a W the two walls come first, in an L keep the
    # most curved boundary last (a fixed pair then has a fixed order).
    w = sum(isinstance(x, Wall) for x in b)
    if w == 3:
        return 'T', b
    for _ in range(3):
        if w == 2:
            if not isinstance(b[2], Wall):
                return 'W', b
        elif not isinstance(b[2], Wall) and all(
                isinstance(x, Wall) or x <= b[2] for x in b[:2]):
            return 'L', b
        b = b[1:]+b[:1]
    raise ValueError('bad boundary')


def place(a, b, r):
    """The disk tangent on the left of the oriented pair a -> b."""
    if isinstance(a, Wall) and isinstance(b, Wall):
        x, y = vertex(a, b)
        z0 = r/(1+a.x*b.x+a.y*b.y)
        return Disk(x+(a.x+b.x)*z0, y+(a.y+b.y)*z0, r)
    if isinstance(a, Wall):
        i, j, ka, kb = a.x, a.y, ZERO, 1/b.r
    elif isinstance(b, Wall):
        i, j, ka, kb = 0-b.x, 0-b.y, 1/a.r, ZERO
    else:
        i, j = (b.x-a.x)/(a.r+b.r), (b.y-a.y)/(a.r+b.r)
        ka, kb = 1/a.r, 1/b.r
    if isinstance(a, Wall):
        x, y = b.x-i*b.r, b.y-j*b.r
    else:
        x, y = a.x+i*a.r, a.y+j*a.r
    t = r*(kb-ka)/(ka+kb)
    u = 2*r*root(ka*kb+(ka+kb)/r)/(ka+kb)
    return Disk(x+t*i-u*j, y+t*j+u*i, r)


def draw(boundary, plan):
    if plan is None:
        return []
    f, rr, children = plan
    bd = list(boundary)
    walls = sum(isinstance(v, Wall) for v in bd)
    if walls == 2:
        while isinstance(bd[2], Wall):
            bd = bd[1:]+bd[:1]
    elif walls <= 1:
        while not isinstance(bd[2], Disk) or any(
                isinstance(v, Disk) and v.r < bd[2].r for v in bd):
            bd = bd[1:]+bd[:1]
    objs = bd+[None]*len(rr)
    D = darts(f+((0, 2, 1),))
    todo = [(0, 1)]
    seen = set()
    while todo:
        i, j = todo.pop()
        if (i, j) in seen:
            continue
        k = D[i, j]
        seen.update(((i, j), (j, k), (k, i)))
        if objs[k] is None:
            objs[k] = place(objs[i], objs[j], rr[k-3])
        todo.extend((v, u) for u, v in ((j, k), (k, i)) if max(u, v) >= 3)
    for i, j in D:
        if max(i, j) >= 3:
            require(gap(objs[i], objs[j]) == 0, 'unrealized edge')
    out = objs[3:]
    for face, child in zip(f, children):
        out.extend(draw(tuple(objs[i] for i in face), child))
    return out


class Search:
    def __init__(self, coords, n, B, budget=0):
        if not 1 <= B <= n:
            raise ValueError('require 1 <= B <= N')
        if not 0 <= budget <= n:
            raise ValueError('require 0 <= budget <= N')
        self.n, self.B, self.budget = n, B, budget
        self.walls, self.R = triangle(coords)
        self.cutoff = self.R/(64*n*n)
        self.maps = [(1, SINGLE)]
        for m, graphs in levels(max(B, budget)):
            self.maps.extend((m, f) for f in sorted(graphs))
        self.templates = {}
        self.memo = {}
        self.grid = []
        self.index = {}
        self.counts = Counter()

    def name(self, v):
        if isinstance(v, Wall):
            return ('w', self.walls.index(v))
        code = v.sexpr()
        if code not in self.index:
            pos = bisect_left(self.grid, v)
            if pos == len(self.grid) or self.grid[pos] != v:
                self.grid.insert(pos, v)
            self.index[code] = ('k', self.grid[pos].sexpr())
        return self.index[code]

    def search(self, boundary, n, remaining):
        if n == 0:
            return {(0, 0): (ZERO, None)}
        kind, bd = rotate(boundary)
        key = tuple(map(self.name, bd)), n, remaining
        if key in self.memo:
            self.counts['reused'] += 1
            return self.memo[key]
        walls = tuple(x for x in bd if isinstance(x, Wall))
        self.counts[kind] += 1
        best = {(0, 0): (ZERO, None)}
        for m, f in self.maps:
            if m > n:
                break
            charge = m if m > self.B else 0
            if charge > remaining:
                continue
            if (kind == 'T' and m == n and m >= 4 and (n, 0) in best):
                sn = [sine(walls[i], walls[(i+1)%3]) for i in range(3)]
                ub = upper(f, [root(1-u*u)/u for u in sn])
                if ub is not None and Q(str(ub))*self.R*self.R < best[n, 0][0]:
                    self.counts['pruned_T'+str(m)] += 1
                    continue
            tk = (kind, tuple(self.name(w) for w in walls) if kind != 'L' else (), f)
            if tk not in self.templates:
                self.templates[tk] = template(kind, walls, self.R, f)
            table = self.templates[tk]
            if table is None:
                continue
            rr = radii(kind, bd, table)
            if min(rr) < self.cutoff:
                # The single disk is the largest disk in the gap.
                if m == 1:
                    break
                continue
            self.counts[kind+str(m)] += 1
            objs = bd + tuple(1/r for r in rr)
            partial = {(m, charge): (sum((r*r for r in rr), ZERO), ())}
            for face in f:
                sub = self.search(tuple(objs[i] for i in face), n-m, remaining-charge)
                nxt = {}
                for (i, u), (v, history) in partial.items():
                    for (j, t), (w, plan) in sub.items():
                        dest = i+j, u+t
                        if i+j <= n and u+t <= remaining:
                            if dest not in nxt or v+w > nxt[dest][0]:
                                nxt[dest] = (v+w, history+(plan,))
                partial = nxt
            for dest, (v, children) in partial.items():
                if dest not in best or v > best[dest][0]:
                    best[dest] = (v, (f, rr, children))
        self.memo[key] = best
        return best

    def run(self):
        result = self.search(self.walls, self.n, self.budget)
        candidates = [v for (i, _), v in result.items() if i == self.n]
        require(candidates, 'missing incumbent')
        value, plan = max(candidates, key=lambda entry: entry[0])
        disks = draw(self.walls, plan)
        verify(self.walls, disks, self.n, value)
        return value, disks


def verify(walls, disks, n, value):
    require(len(disks) == n, 'count')
    require(all(d.r > 0 for d in disks), 'positive radius')
    require(all(gap(w, d) >= 0 for d in disks for w in walls), 'outside')
    require(all(gap(a, b) >= 0 for a, b in combinations(disks, 2)), 'overlap')
    require(sum((d.r*d.r for d in disks), ZERO) == value, 'area')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('N', type=int)
    parser.add_argument('--core', type=int, required=True,
                        help='regular block size limit B, 1 <= B <= N')
    parser.add_argument('--budget', type=int, default=0,
                        help='total disks allowed in larger blocks (K)')
    parser.add_argument('--vertices', nargs=6, default='0 0 4 0 0 3'.split())
    args = parser.parse_args()
    coords = list(zip(args.vertices[::2], args.vertices[1::2]))
    sys.setrecursionlimit(max(2000, 20*args.N))
    task = Search(coords, args.N, args.core, args.budget)
    value, ds = task.run()
    def encode(v):
        return v.sexpr()
    print(json.dumps({
        'N': args.N, 'B': args.core, 'K': args.budget, 'input': coords,
        'scope': 'global (exhaustive)' if args.N == max(args.core, args.budget) else 'restricted (budget and cutoff)',
        'area_over_pi': encode(value), 'disks_x_y_r': [[encode(d.x), encode(d.y), encode(d.r)] for d in ds],
        'verified_exact_feasibility': True, 'counters': task.counts
    }, indent=2))


if __name__ == '__main__':
    main()
