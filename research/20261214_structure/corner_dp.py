"""Exact prototype for the central region and the three corner recurrences.

A small --cap restricts the search. No global claim for truncated runs.
Requires z3-solver and the adjacent 20261214_poly project.
"""
import argparse
from fractions import Fraction
from collections import Counter
from pathlib import Path
import json
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / '20261214_poly'))
import exact as geom


def expand(plan, factor):
    """Scale one finite template without expanding the continuation."""
    if plan is None:
        return None
    f, rr, ch = plan
    return f, tuple(factor*r for r in rr), [expand(x, factor) for x in ch]


class Corners:
    def __init__(self, coords, n, cap):
        if not 1 <= cap <= n:
            raise ValueError('require 1 <= cap <= N')
        self.n, self.cap = n, cap
        self.g = geom.Search(coords, n, cap)
        # The normalized corner templates are independent of the global cutoff.
        self.g.cutoff = geom.ZERO
        self.walls = self.g.walls
        self.sn = [geom.sine(self.walls[i], self.walls[(i+1)%3]) for i in range(3)]
        self.short = max(range(3), key=lambda i: self.sn[i])
        self.others = [i for i in range(3) if i != self.short]
        self.stats = Counter()
        self.best = None

    def templates(self, corner=None):
        """Emit central templates (T) or single corner steps (W).
        All L faces are solved within the total size limit of this template.
        """
        central = corner is None
        kind = 'T' if central else 'W'
        limit = min(self.cap, self.n if central else self.n-1)
        walls = self.walls if central else (
            self.walls[corner], self.walls[(corner+1)%3])
        boundary = walls if central else walls+(geom.ONE,)
        for m, f in self.g.maps:
            if m > limit:
                break
            if central and m == self.n and m >= 4 and self.best is not None:
                hs = [geom.root(1-s*s)/s for s in self.sn]
                bound = geom.upper(f, hs)
                if bound is not None and geom.Q(str(bound))*self.g.R*self.g.R < self.best[0]:
                    self.stats['pruned_central'] += 1
                    continue
            tm = geom.template(kind, walls, self.g.R, f)
            if tm is None:
                continue
            rr = geom.radii(kind, boundary, tm)
            objs = boundary+tuple(1/r for r in rr)
            ports = {}
            partial = {m: (sum((r*r for r in rr), geom.ZERO), ())}
            for j, face in enumerate(f):
                bd = tuple(objs[i] for i in face)
                typ, rot = geom.rotate(bd)
                if typ == 'W':
                    i = self.walls.index(rot[0])
                    geom.require(rot[1] == self.walls[(i+1)%3], 'wall order')
                    ports[i] = (j, 1/rot[2])
                    partial = {k: (v, prev+(None,)) for k, (v, prev) in partial.items()}
                    continue
                geom.require(typ == 'L', 'bad child')
                table = self.g.search(bd, limit-m, 0)
                nxt = {}
                for k, (v, prev) in partial.items():
                    for (l, _), (w, child) in table.items():
                        if k+l <= limit and (k+l not in nxt or v+w > nxt[k+l][0]):
                            nxt[k+l] = (v+w, prev+(child,))
                partial = nxt
            geom.require(set(ports) == (set(range(3)) if central else {corner}), 'ports')
            for k, (v, ch) in partial.items():
                self.stats[kind+'_templates'] += 1
                yield k, v, (f, rr, ch), ports

    def corner_table(self, i):
        limit = min(self.cap, self.n-1) if i == self.short else self.n-1
        options = list(self.templates(i))
        dp = [(geom.ZERO, None)]
        for n in range(1, limit+1):
            win = None
            for k, area, plan, ports in options:
                if k > n:
                    continue
                face, scale = ports[i]
                val = area+scale*scale*dp[n-k][0]
                self.stats['step_tests'] += 1
                if win is None or val > win[0]:
                    win = (val, (plan, face, scale, n-k))
            geom.require(win is not None, 'incomplete corner table')
            dp.append(win)
        return dp

    def run(self):
        dp = [self.corner_table(i) for i in range(3)]
        h, (i, j) = self.short, self.others
        for k, area, plan, ports in self.templates():
            coeff = [ports[t][1]**2 for t in range(3)]
            for a in range(min(self.n-k+1, len(dp[h]))):
                rest = self.n-k-a
                base = area+coeff[h]*dp[h][a][0]
                for b in range(rest+1):
                    score = base+coeff[i]*dp[i][b][0]+coeff[j]*dp[j][rest-b][0]
                    self.stats['joins'] += 1
                    if self.best is None or score > self.best[0]:
                        self.best = score, plan, ports, {h:a, i:b, j:rest-b}
        geom.require(self.best is not None, 'empty central table')
        opt, central, ports, alloc = self.best
        f, rr, children = central
        result = f, rr, list(children)
        for i in range(3):
            n = alloc[i]
            parent = result[2]
            pos, scale = ports[i]
            while n:
                block, next_pos, multiplier, n = dp[i][n][1]
                parent[pos] = expand(block, scale)
                parent = parent[pos][2]
                pos, scale = next_pos, scale*multiplier
        disks = geom.draw(self.walls, result)
        geom.verify(self.walls, disks, self.n, opt)
        return opt, disks, alloc


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('N', type=int)
    p.add_argument('--cap', type=int, required=True,
                   help='central and step size limit, also limits total disks in widest corner')
    p.add_argument('--vertices', nargs=6, default='0 0 4 0 0 3'.split())
    argv = []
    for item in sys.argv[1:]:
        if item.startswith('-') and not item.startswith('--'):
            try:
                Fraction(item)
                item = ' '+item
            except (ValueError, ZeroDivisionError):
                pass
        argv.append(item)
    opts = p.parse_args(argv)
    sys.setrecursionlimit(max(2000, 20*opts.N))
    pts = list(zip(opts.vertices[::2], opts.vertices[1::2]))
    task = Corners(pts, opts.N, opts.cap)
    v, ds, alloc = task.run()
    print(json.dumps(dict(
        N=opts.N, cap=opts.cap, vertices=pts,
        scope='global (exhaustive)' if opts.N == opts.cap else 'restricted (template and widest-corner caps)',
        area_over_pi=v.sexpr(), disks_x_y_r=[[d.x.sexpr(), d.y.sexpr(), d.r.sexpr()] for d in ds],
        corner_counts=alloc, stats=task.stats, exact_feasibility_checked=True
    ), indent=2))


if __name__ == '__main__':
    main()

