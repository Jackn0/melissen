"""Exact priorities for greedy insertion, using only rational arithmetic.

No irreducibility or independence hypothesis on the positive radicals.
A Quad tagged j has rational or strictly lower-tagged coefficients.
"""
from fractions import Fraction as F
from math import isqrt


class Quad:
    __slots__ = ("tag", "d", "a", "b")

    def __init__(self, tag, d, a, b):
        self.tag, self.d, self.a, self.b = tag, d, a, b

    def __neg__(self):
        return Quad(self.tag, self.d, -self.a, -self.b)

    def __add__(self, other):
        if not isinstance(other, Quad) or other.tag < self.tag:
            return Quad(self.tag, self.d, self.a + other, self.b)
        if other.tag > self.tag:
            return other + self
        return lift(self, self.a + other.a, self.b + other.b)

    __radd__ = __add__

    def __mul__(self, other):
        if not isinstance(other, Quad) or other.tag < self.tag:
            return lift(self, self.a * other, self.b * other)
        if other.tag > self.tag:
            return other * self
        return lift(self, self.a * other.a + self.b * other.b * self.d,
                    self.a * other.b + self.b * other.a)

    __rmul__ = __mul__


def lift(base, a, b):
    if b == 0:
        return a
    return Quad(base.tag, base.d, a, b)


def sign(x):
    if not isinstance(x, Quad):
        return (x > 0) - (x < 0)
    m, n = sign(x.a), sign(x.b)
    if not m:
        return n
    if not n or m == n:
        return m
    return m * sign(x.a * x.a + -(x.b * x.b * x.d))


def positive_root(x, tag):
    # Every call in exact_parameters has a strictly positive radicand.
    if not isinstance(x, Quad):
        a, b = isqrt(x.numerator), isqrt(x.denominator)
        if a*a == x.numerator and b*b == x.denominator:
            return F(a, b)
    return Quad(tag, x, 0, 1)


def mul_bounds(x, y, unit):
    """Closed interval product on a shared fixed-point grid."""
    products = x[0]*y[0], x[0]*y[1], x[1]*y[0], x[1]*y[1]
    return min(products)//unit, -((-max(products))//unit)


class Parameter:
    """Exact λ = t + sqrt(1+t²), t = a + sqrt(b) = tan(vertex angle / 2)."""

    def __init__(self, i, a, b, unit):
        self.unit = unit
        t = a + positive_root(b, 2*i)
        self.lam = t + positive_root(1 + t*t, 2*i+1)
        self.even_powers = [1, self.lam*self.lam]
        # The rational filter uses unexpanded expressions to avoid cancellation.
        t0 = (unit*a).__floor__() + isqrt((b*unit*unit).__floor__())
        lo, hi = max(0, t0), t0+2
        self.bounds = lo+isqrt(unit*unit+lo*lo), hi+isqrt(unit*unit+hi*hi)+1
        self.square = mul_bounds(self.bounds, self.bounds, unit)


    def factor(self, k):
        """Memoize λ^(2k) on demand. At most N distinct exponents per corner."""
        powers = self.even_powers
        if k >= len(powers):
            powers.extend([None]*(k+1-len(powers)))
        pending = []
        while powers[k] is None:
            pending.append(k)
            k //= 2
        value = powers[k]
        for j in reversed(pending):
            value = value*value
            if j % 2:
                value = value*powers[1]
            powers[j] = value
        return value


def exact_parameters(tan_parts, guard=0):
    unit = 1 << (160 + 4*guard)
    # Reuse equal parameter descriptors for symmetric inputs.
    cache = {}
    for i, (a, b) in enumerate(tan_parts):
        cache.setdefault((a, b), Parameter(i, a, b, unit))
    return [cache[tuple(t)] for t in tan_parts]


ZERO, ONE, SQUARE = (0, 0, 0), (1, 0, 0), (0, 0, 1)


class ExactKey:
    """Normalized bend λ^(2k)(A+Bλ+Cλ²), with optional boundary coefficients."""

    __slots__ = ("p", "k", "power_bounds", "abc", "walls", "serial", "lo", "hi")

    def __init__(self, p, k, power_bounds, abc, walls, serial):
        self.p, self.k, self.power_bounds = p, k, power_bounds
        self.abc, self.walls, self.serial = abc, walls, serial
        a, b, c = abc
        x, y = p.bounds, p.square
        m = a*p.unit + min(b*x[0], b*x[1]) + min(c*y[0], c*y[1])
        M = a*p.unit + max(b*x[0], b*x[1]) + max(c*y[0], c*y[1])
        self.lo, self.hi = mul_bounds(power_bounds, (m, M), p.unit)

    def exact_value(self):
        a, b, c = self.abc
        x = self.p.lam
        return self.p.factor(self.k) * (a+(b+c*x)*x)

    def __lt__(self, other):
        if self.hi < other.lo:
            return True
        if other.hi < self.lo:
            return False
        if self.p is other.p and self.k == other.k and self.abc == other.abc:
            return self.serial < other.serial
        diff = sign(self.exact_value() + -other.exact_value())
        return diff < 0 or (diff == 0 and self.serial < other.serial)


def child_key(ids, removed, key, params, serial):
    """A branch begins with two successive corner disks and one common wall."""
    if ids[2] < 0:
        p = params[-1-ids[removed]]
        return ExactKey(p, 0, (p.unit, p.unit), SQUARE, None, serial)
    p, k, bounds = key.p, key.k, key.power_bounds
    if ids[1] < 0:
        if removed == 2:
            higher = mul_bounds(bounds, p.square, p.unit)
            return ExactKey(p, k+1, higher, SQUARE, None, serial)
        return ExactKey(p, k, bounds, (1, 2, 1), (ZERO, ONE, SQUARE), serial)
    # Descartes reflection over three fixed boundaries.
    old = key.walls[removed]
    fixed = key.walls[:removed]+key.walls[removed+1:]+(key.abc,)
    new = tuple(2*(x+y+z)-w for (x,y,z),w in zip(zip(*fixed), old))
    return ExactKey(p, k, bounds, new, fixed, serial)



# Increase this only after an unbroken run of every certified size.
ATLAS_THROUGH = 13
ATLAS_PROOF = "atlas/THIRTEEN.md"


def optimality_proof(n, prefix):
    if prefix is None:
        return None
    through = max(min(ATLAS_THROUGH, n), prefix["through_n"])
    return {
        "through_n": through,
        "covers_requested_n": through == n,
        "proof": ATLAS_PROOF if through <= ATLAS_THROUGH else prefix["proof"],
        "atlas_through": ATLAS_THROUGH,
        "atlas_proof": ATLAS_PROOF,
        "scope": "Ideal greedy disks only. Coverage outside these sufficient conditions is undetermined.",
    }


class PrefixTest:
    """Test B = R/g <= 8 and the earlier 6, 5, 4, 25/12 and width criteria.

    Compare an enclosing integer bracket first and use exact radical signs
    when it overlaps. P is the perimeter, L the longest side.
    """

    def __init__(self, edge2, params):
        unit = self.unit = params[0].unit
        longest2 = max(edge2)
        self.ratios = tuple(q/longest2 for q in edge2)
        low = sum(isqrt(q.numerator*unit*unit//q.denominator) for q in self.ratios)
        sq3 = isqrt(3*unit*unit)
        self.lo = unit + (sq3*unit)//(low+3)
        self.hi = unit + ((sq3+1)*unit+low-1)//low
        self.through = self.sixth_through = self.fifth_through = self.quarter_through = self.chain_through = self.width_through = 1

    def at_most(self, key, num, den=1):
        if den*key.hi <= num*self.unit:
            return True
        if den*key.lo > num*self.unit:
            return False
        return sign(den*key.exact_value() + -num) <= 0

    def passes(self, key):
        return self.at_most(key, 8)

    def passes_sixth(self, key):
        return self.at_most(key, 6)

    def passes_fifth(self, key):
        return self.at_most(key, 5)

    def passes_quarter(self, key):
        return self.at_most(key, 4)

    def passes_chain(self, key):
        return self.at_most(key, 25, 12)

    def passes_width(self, key):
        if key.hi <= self.lo:
            return True
        if key.lo > self.hi:
            return False
        # B>=1, so both sides of (B-1)*(P/L) <= sqrt(3) are nonnegative.
        perimeter = sum(positive_root(q, 6+j) for j,q in enumerate(self.ratios))
        x = (key.exact_value() + -1)*perimeter
        return sign(x*x + -3) <= 0

    def examine(self, index, key):
        # index is zero based. A failed prefix cannot be extended by this test.
        if index == self.through and self.passes(key):
            self.through += 1
        if index == self.sixth_through and self.passes_sixth(key):
            self.sixth_through += 1
        if index == self.fifth_through and self.passes_fifth(key):
            self.fifth_through += 1
        if index == self.quarter_through and self.passes_quarter(key):
            self.quarter_through += 1
        if index == self.chain_through and self.passes_chain(key):
            self.chain_through += 1
        if index == self.width_through and self.passes_width(key):
            self.width_through += 1

    def result(self, n):
        return {
            "criterion": "g_k/R >= 1/8",
            "criterion_holds": self.through == n,
            "through_n": self.through,
            "comparison": "exact_real_algebraic",
            "proof": "apex/EIGHTH.md",
            "sixth": {
                "criterion": "g_k/R >= 1/6",
                "criterion_holds": self.sixth_through == n,
                "through_n": self.sixth_through,
                "proof": "apex/SIXTH.md",
            },
            "fifth": {
                "criterion": "g_k/R >= 1/5",
                "criterion_holds": self.fifth_through == n,
                "through_n": self.fifth_through,
                "proof": "search/TFIFTH.md",
            },
            "quarter": {
                "criterion": "g_k/R >= 1/4",
                "criterion_holds": self.quarter_through == n,
                "through_n": self.quarter_through,
                "proof": "endcap/QUARTER.md",
            },
            "chain": {
                "criterion": "g_k/R >= 12/25",
                "criterion_holds": self.chain_through == n,
                "through_n": self.chain_through,
                "proof": "chain/CHAINS.md",
            },
            "width": {
                "criterion": "g_k/R >= H/(H+sqrt(3)*R), H = minimum altitude",
                "criterion_holds": self.width_through == n,
                "through_n": self.width_through,
                "proof": "theory/PREFIX.md",
            },
            "scope": "Ideal greedy prefix only. Failure is inconclusive. Rounded coordinates and shrunken witnesses are not asserted optimal.",
        }

