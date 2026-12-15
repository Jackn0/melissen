"""Certified upper bound for a T core. Floats suggest two vectors only."""
from fractions import Fraction as F
import math


def interval(q):
    if q.is_rational():
        x = q.as_fraction()
        return x, x
    return q.lower(20).as_fraction(), q.upper(20).as_fraction()


def bounds_sqrt(x):
    s = 1 << 64
    k = math.isqrt((x.numerator*s*s)//x.denominator)
    return F(k, s), F(k+1, s)


def view(f, h):
    pairs = [(0, 1), (1, 2), (0, 2)]
    m = (len(f)-1)//2
    fan = {i: [] for i in range(3, m+3)}
    corners, along = {}, []
    for face in f:
        a, b, c = sorted(face)
        if b < 3:
            corners[a, b] = c
        elif a < 3:
            along.append((b, c))
        for i in face:
            if i >= 3:
                fan[i].append(tuple(j for j in (a, b, c) if i != j))
    return fan, corners, along, dict(zip(pairs, h))


def propose(fan, angles):
    # Relax the log radii. A tiny signed target deficit produces two strict
    # comparison vectors when all interior vertices are linked to the anchor.
    real = {k: float(v[0]) for k, v in angles.items()}

    def suggest(eps):
        x = {i: 1.0 for i in fan}
        for _ in range(600):
            err = 0.0
            for i, sides in fan.items():
                if i == 3:
                    continue
                angle = 0.
                for a, b in sides:
                    if b < 3:
                        angle += math.atan(real[a, b])
                    elif a < 3:
                        angle += math.atan2(x[b], x[i])
                    else:
                        angle += math.atan2(x[a]*x[b], x[i]*math.sqrt(
                            x[i]**2+x[a]**2+x[b]**2))
                r = angle-math.pi-eps
                err = max(err, abs(r))
                x[i] *= math.exp(1.4*r/len(sides))
            if err < abs(eps)*0.001:
                break
        return {i: F(round(v*2**42), 2**42) for i, v in x.items()}

    return suggest(1e-6), suggest(-1e-6)


def strict(fan, angles, x, lower):
    if x[3] != 1 or min(x.values()) <= 0:
        return False
    for i, sides in fan.items():
        if i == 3:
            continue
        re, im = F(1), F(0)
        for a, b in sides:
            if b < 3:
                u, v = F(1), angles[a, b][0 if lower else 1]
            elif a < 3:
                u, v = x[i], x[b]
            else:
                q = bounds_sqrt(x[i]**2+x[a]**2+x[b]**2)
                u, v = x[i]*q[1 if lower else 0], x[a]*x[b]
            re, im = re*u-im*v, re*v+im*u
            if im <= 0:
                if not lower:
                    return False
                if im < 0:
                    break
        else:
            if lower:
                return False
    return True


def certified(f, h_intervals, x, y):
    """Return an upper bound on sum (r_i/R)^2, or None on failed check."""
    fan, corners, along, angles = view(f, h_intervals)
    if not (strict(fan, angles, x, True) and strict(fan, angles, y, False)):
        return None
    semiperim = sum(lo*x[corners[e]]**2 for e, (lo, _) in angles.items())
    semiperim += sum(x[i]*x[j] for i, j in along)
    if semiperim <= 0:
        return None
    scale = sum(hi for _, hi in angles.values())/semiperim
    return sum(v**4 for v in y.values()) * scale**2


def upper(f, h):
    angles = list(map(interval, h))
    fan, _, _, data = view(f, angles)
    try:
        x, y = propose(fan, data)
    except (ValueError, OverflowError, ZeroDivisionError):
        return None
    return certified(f, angles, x, y)
