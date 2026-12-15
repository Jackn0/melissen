"""Exact checks for the prototype. python -B tests.py"""
from exact import (Q, Search, Disk, Wall, rotate, radii, verify,
                   root, triangle, levels, template, draw, gap, SINGLE, sine)
from core_maps import T, primitive
from prune import upper
from itertools import permutations, combinations
import z3

def run():
    from exact import ZERO, ONE
    P = [(0, 0), (4, 0), (0, 3)]
    walls, R = triangle(P)
    octa = next(iter(next(levels(3))[1]))
    assert R == 1
    assert [primitive(m) for m in range(1, 6)] == [1, 0, 1, 3, 12]
    assert T(4) == 68
    print('z3', z3.get_version_string(), 'T4', T(4), 'primitive 1..5', [primitive(m) for m in range(1, 6)])
    sn = [sine(walls[i], walls[(i+1)%3]) for i in range(3)]
    h = [root(1-u*u)/u for u in sn]
    expected = [R, (1-sn[0])/(1+sn[0]), (1-sn[1])/(1+sn[1]), ((1-sn[0])/(1+sn[0]))**2]
    # For this triangle the fourth largest is in the same corner as the second.
    assert expected[-1] > (1-sn[2])/(1+sn[2])
    want = sum((r*r for r in expected), ZERO)
    for n, b, k in ((1, 1, 0), (2, 2, 0), (3, 3, 0), (4, 1, 4), (4, 4, 0), (4, 1, 3), (4, 1, 0)):
        t = Search(P, n, b, k)
        value, disks = t.run()
        assert value == sum((r*r for r in expected[:n]), ZERO)
        if max(k, b) == 4:
            assert t.counts['pruned_T4'] == 3
        print('N,B,K', n, b, k, 'area/pi', value, dict(t.counts), flush=True)

    for f in sorted(list(levels(4))[-1][1]):
        ub = upper(f, h)
        assert ub is not None and Q(str(ub)) < want
        print('four-disk T core, certified upper bound (rounded up)', (ub*10**8).__ceil__()/10**8)

    # Do not test only winners. Reconstruct the rejected T, W and L octahedra.
    def reconstruct(bd, f):
        keys = tuple(d if isinstance(d, Wall) else 1/d.r for d in bd)
        kind, rot = rotate(keys)
        walls0 = tuple(v for v in rot if isinstance(v, Wall))
        rr = radii(kind, rot, template(kind, walls0, R, f))
        ds = draw(bd, (f, rr, [None]*len(f)))
        for a in ds:
            assert all(gap(a, d) >= 0 for d in bd)
        for a, d in combinations(ds, 2):
            assert gap(a, d) >= 0
        print(kind, 'block', len(rr), 'all edge and clearance checks passed', flush=True)
        return ds

    reconstruct(walls, octa)
    I, = reconstruct(walls, SINGLE)
    W = (walls[0], walls[1], I)
    reconstruct(W, octa)
    cap, = reconstruct(W, SINGLE)
    L = (Wall(ZERO, ONE, ZERO), Disk(ONE, ONE, ONE), Disk(Q(-1), ONE, ONE))
    reconstruct(L, octa)
    reconstruct((Disk(ZERO, ZERO, ONE), Disk(Q(4), ZERO, Q(3)),
                 Disk(ZERO, Q(3), Q(2))), octa)
    # Translation in a strip makes the cap independent of block order.
    states = []
    for order in permutations((SINGLE, octa)):
        bd = (ZERO, ONE, ONE)
        for f in order:
            cap_curv = 1/radii('L', bd, template('L', (), R, f))[0]
            bd = bd[:2]+(cap_curv,)
        states.append(bd[2])
    assert states[0] == states[1] == (2+root(Q(2)))**2
    print('L permutations end at identical cap curvature', states[0])
    for p in (P[::-1], [(1, 1), (7, 1), (1, 9)], [('1/3','1/7'),('4/3','1/7'),('1/3','8/7')]):
        task = Search(p, 2, 2)
        value, ds = task.run()
        verify(task.walls, ds, 2, value)
    try:
        Search([(0,0),(1,1),(2,2)], 1, 1)
        raise AssertionError('degenerate triangle accepted')
    except ValueError:
        pass
    print('orientation, scaling, rational inputs, degenerate rejection passed')
    print('PASS')

if __name__ == '__main__':
    run()
