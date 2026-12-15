"""Independent, standard-library checks for constants and sample outputs."""
from fractions import Fraction as F
from itertools import combinations
import json
from math import isqrt
from pathlib import Path

base = Path(__file__).resolve().parent


def read(name):
    return json.loads((base/name).read_text())


def rational(expr):
    if expr.startswith('(/ '):
        _, a, b = expr[1:-1].split()
        return F(a)/F(b)
    return F(expr)


def constants():
    a, d, e = F(1, 10**12), F(1, 10**14), F(1, 10**32)
    s, j, eta = F(1, 10**300), 10**60, F(1, 10**180)
    assert 4*F(1, 10**6) < (1-a)/8192 and a/4 > d
    assert e/d**2 < 1
    assert e*a**3*d/8 > 10**90*eta
    assert e*d*j/(4*128) > 10**9
    assert 2*j*s < a/2
    assert 20*j/a + 2*10**6*j*j < 10**150
    assert 2*10**6*j*(2*s*j+2*s*s) < 1
    assert (10**331+10**8)/eta < 10**512
    assert F(1, 10**5 * 128**2) > e
    assert F(1,4)*(1-F(49,64))*(F(1,16)-F(44,1000)-F(1,128)) > F(1,10**4)
    print('PASS exact constant comparisons')


def root(x):
    r = F(isqrt(x.numerator), isqrt(x.denominator))
    assert r*r == x
    return r


def greedy(n, qs):
    # Radius ratios of the full greedy tree, no template budget.
    heap = [(q, 'W', q) for q in qs]
    vals = [F(1)]
    def add_gap(a,b,c):
        h = root(a*b+b*c+c*a)
        heap.append((1/(a+b+c+2*h), 'L', (a,b,c)))
    while len(vals)<n:
        j = max(range(len(heap)), key=lambda i:heap[i][0])
        r, tag, info = heap.pop(j)
        vals.append(r)
        if tag=='W':
            q = info
            heap.append((r*q, 'W', q))
            for _ in range(2):
                add_gap(F(0), q/r, 1/r)
        else:
            for a,b in combinations(info,2):
                add_gap(a,b,1/r)
    return vals


def words(n, q):
    # Enumerate all compositions into 1 and 2. The side choice within
    # a step of size two is immaterial because the walls are symmetric.
    if n == 0:
        yield F(0)
        return
    for x in words(n-1, q):
        yield q*q*(1+x)
    if n >= 2:
        for x in words(n-2, q):
            yield q*q*(1+x+1/(1+root(q))**4)


def fourteen():
    sample = read('fourteen.json')
    assert sample['cap'] == 2 and sample['scope'].startswith('restricted')
    disks = [tuple(map(rational, row)) for row in sample['disks_x_y_r']]
    assert len(disks) == 14
    for x,y,r in disks:
        assert r > 0 and y >= r
        # 140,480 gives a 7:24:25 line, and 476,480 a 119:120:169 line.
        assert 24*x-7*y >= 25*r and 120*(616-x)-119*y >= 169*r
    for (x,y,r),(u,v,s) in combinations(disks,2):
        assert (x-u)**2+(y-v)**2 >= (r+s)**2
    v = sum(r*r for _,_,r in disks)
    assert v == rational(sample['area_over_pi'])
    qs = [F(4,9), F(16,49), F(1,4)]
    scores = [[[v for v in words(n, q)] for n in range(14)] for q in qs]
    best, count = 0, 0
    for k in range(3):
        for i in range(14-k):
            for x in scores[0][i]:
                for y in scores[1][13-i-k]:
                    for z in scores[2][k]:
                        best = max(best, 165**2*(1+x+y+z))
                        count += 1
    assert best == v
    print('PASS 14-disk rational feasibility and restricted maximum, tested',count,'allocations and words')
    g = greedy(14, qs)
    value = sum(r*r for r in g)*165**2
    assert F(1,128) <= g[-1] < F(1,8)
    print('g14/R =',g[-1],'greedy score minus restricted score =',value-v)
    print('greedy score / R^2 =',float(value/165**2),'restricted score / R^2 =',float(v/165**2))


def certificates():
    for file, n in [('arc',8),('l128',48),('ninth',10),('base',8),('mix',104),('quarter',2)]:
        lines = (base/'cert'/(file+'.log')).read_text().splitlines()
        assert sum(line.startswith('OK') for line in lines)==n, file
    old = base.parent/'20261213T062805Z'/'search'
    assert (base/'cert/arc.log').read_bytes() == (old/'arc_convex128.log').read_bytes()
    def counts(path):
        return [s.split()[:8] for s in path.read_text().splitlines()]
    assert counts(base/'cert/l128.log')==counts(old/'l128.log')
    print('PASS certificate counts and earlier reference logs')
    four = read('four.json')
    other = read('../20261214_poly/t4.json')
    assert four['scope'].startswith('global')
    assert four['area_over_pi']==other['area_over_pi']
    print('PASS exhaustive 4-disk score agrees with earlier solver')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Do not disable assertions')
    constants()
    certificates()
    fourteen()
