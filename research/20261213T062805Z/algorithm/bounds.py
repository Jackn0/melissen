"""Rigorous lower and upper bounds on optimal disk coverage.

The streaming estimator uses the integer brackets of each popped bend.
The offline verifier also recomputes coverage by an independent pair of heaps.
"""
from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

UNIT = 1 << 160


def updiv(a, b):
    return -((-a)//b)


def pi_bounds(unit):
    """Machin's identity with alternating-series enclosures."""
    def at(q):
        low, high = 0, 0
        power = q
        for k in range(unit.bit_length()+1):
            den = power*(2*k+1)
            if den > unit:
                return (low-1, high) if k % 2 else (low, high+1)
            v = -unit if k % 2 else unit
            low += v//den
            high += updiv(v, den)
            power *= q*q
        raise ArithmeticError("atan series truncation failed")
    a, b = at(5), at(239)
    return F(16*a[0]-4*b[1], unit), F(16*a[1]-4*b[0], unit)


def show_bracket(pair, digits):
    out = []
    with localcontext() as ctx:
        ctx.prec = digits+3
        for q, rounding in zip(pair, (ROUND_FLOOR, ROUND_CEILING)):
            ctx.rounding = rounding
            out.append(str(Decimal(q.numerator)/Decimal(q.denominator)))
    return out


def shape_guard(edge2, area2, vertices):
    longest = max(edge2)
    size2 = max(longest, max(x*x for v in vertices for x in v if x is not None))
    spread = 9*size2*longest/(4*area2)
    return max(0, (spread.numerator.bit_length()-spread.denominator.bit_length()+1)//6)


def sqrt_bracket(x):
    """Relative-width enclosure; tiny positive triangles must not round to zero."""
    if x <= 0:
        raise ValueError("Positive radical required")
    scale = F(2)**((x.numerator.bit_length()-x.denominator.bit_length())//2)
    z = x*(UNIT*UNIT)/(scale*scale)
    a = isqrt(z.numerator//z.denominator)
    return (scale*a/UNIT, scale*(a+1)/UNIT)


@lru_cache(maxsize=64)
def profile_upper(n):
    """1 - (2/25) N^(-271/500), rounded outward on a 160-bit grid."""
    if type(n) is not int or n < 1:
        raise ValueError("Positive integer count required")
    limit = UNIT**500 // n**271
    # The decimal guess affects speed only. Prove the floor by integer powers.
    with localcontext() as ctx:
        ctx.prec = 62
        guess = int(Decimal(UNIT)*Decimal(n)**(Decimal(-271)/500))
    if not (0 <= guess <= UNIT and guess**500 <= limit < (guess+1)**500):
        lo, hi = 0, UNIT+1
        while hi-lo > 1:
            mid = (lo+hi)//2
            if mid**500 <= limit:
                lo = mid
            else:
                hi = mid
        guess = lo
    return 1-F(2*guess,25*UNIT)


@lru_cache(maxsize=128)
def wall_power_floor(k, p):
    """The floor of UNIT * (k/UNIT)^(p/163), proved with integers."""
    if type(k) is not int or not 0 <= k <= 4*UNIT or p not in (87, 125):
        raise ValueError("Out-of-range radial power")
    if k == 0:
        return 0
    target = k**p * UNIT**(163-p)
    with localcontext() as ctx:
        ctx.prec = 62
        guess = int(Decimal(UNIT)*(Decimal(k)/UNIT)**(Decimal(p)/163))
    if not (guess >= 0 and guess**163 <= target < (guess+1)**163):
        lo, hi = 0, 4*UNIT+1
        while hi-lo > 1:
            mid = (lo+hi)//2
            if mid**163 <= target:
                lo = mid
            else:
                hi = mid
        guess = lo
    return guess


def wall_upper(x_lo, x_hi):
    """Outward bound from radial/WALL.md, x=area/(pi*R^2*N)."""
    if not 0 < x_lo <= x_hi:
        raise ValueError("Invalid radial scale bracket")
    cap = 1/x_lo
    if x_hi > 4:
        # Includes a bracket straddling 4. The single-disk bound is valid
        # on both sides and dominates near 4.
        return min(F(1), cap)
    k = (x_lo.numerator*UNIT)//x_lo.denominator
    loss = F(33*wall_power_floor(k, 87)+4*wall_power_floor(k, 125), 250*UNIT)
    return min(cap, 1-loss)


class CoverageSum:
    """Bounds on (sum of squared radii)/R^2, including the incircle."""
    __slots__ = ("low", "high")

    def __init__(self):
        self.low = self.high = UNIT

    def add(self, key):
        unit = key.p.unit
        # Every selected bend is at least one in this normalization.
        lo, hi = max(unit, key.lo), key.hi
        if hi < lo:
            raise ArithmeticError("Invalid bend bracket")
        grid = UNIT*unit*unit
        self.low += grid//(hi*hi)
        self.high += updiv(grid,lo*lo)


def coverage_bounds(n, edge2, proven, digits, moments=None, ideal=None, witness=None):
    """Use the normalized radial scale, power and strengthened odd bounds.

    Arguments are exact rationals. 'proven' concerns the mathematical greedy
    packing only. In particular, it never certifies the smaller witness optimal.
    """
    ratios = [q/max(edge2) for q in edge2]
    sides = [sqrt_bracket(q) for q in ratios]
    per_lo, per_hi = map(sum, zip(*sides))
    area_lo, area_hi = sqrt_bracket((sum(ratios)**2-2*sum(q*q for q in ratios))/16)
    p_lo,p_hi = pi_bounds(UNIT)
    if ideal is None:
        if moments is None:
            raise ValueError("Missing greedy radius sum")
        ideal = (4*p_lo*area_lo*moments.low/(UNIT*per_hi**2),
                 4*p_hi*area_hi*moments.high/(UNIT*per_lo**2))
    eta, eta_hi = ideal
    if eta <= 0 or eta > eta_hi:
        raise ArithmeticError("Invalid greedy coverage interval")
    l_star = min(per_hi,sqrt_bracket(4*p_hi*area_hi/eta)[1])
    shape = p_lo*sum(a**3 for a,b in sides)
    shape /= 48*area_hi*l_star*n*sqrt_bracket(F(n))[1]
    odd = 1/(1+F(1,2*n)+shape)
    power = profile_upper(n)
    wall = wall_upper(per_lo**2/(4*p_hi*area_hi*n),
                      per_hi**2/(4*p_lo*area_lo*n))
    global_upper = min(odd, power, wall)
    if proven:
        global_upper = min(global_upper, eta_hi)
    if global_upper < eta:
        raise ArithmeticError("Certified upper and lower bounds disagree")
    def upper(x):
        return show_bracket((x,x),digits)[1]
    result = {
        "optimal_coverage": show_bracket((eta,global_upper),digits),
        "ideal_greedy_coverage": show_bracket(ideal,digits),
        "ideal_greedy_gap_upper": "0" if proven else upper(global_upper-eta),
        "odd_upper": upper(odd),
        "power_upper": upper(power),
        "wall_upper": upper(wall),
        "proofs": ["theory/ODD.md", "profile/PHYSICAL.md", "radial/WALL.md"],
        "units": "Fractions of triangle area. Gaps are additive upper bounds.",
    }
    if witness is not None:
        w0,w1 = witness
        if w0 <= 0 or w0 > w1 or global_upper < w0:
            raise ArithmeticError("Invalid witness coverage")
        result["rational_witness_coverage"] = show_bracket(witness,digits)
        result["rational_witness_gap_upper"] = upper(global_upper-w0)
    return result
