#!/usr/bin/env python3
"""Offline verifier for layout.json. Arithmetic uses integers/rationals.

Two independent bounds on the greedy target are obtained by running
monotone heap recurrences with lower and upper rounded normalized bends.
Separately check a rational feasible packing with slightly smaller radii.
"""
from __future__ import annotations

import argparse
from fractions import Fraction as F
from heapq import heappop, heappush
from math import isqrt, lcm
import json
import hashlib
from pathlib import Path

if __package__ or __name__ == "algorithm.verify":
    # Python 3.9 zipimport may leave __package__ unset while loading this module.
    from algorithm.bounds import (updiv, pi_bounds, show_bracket, shape_guard,
                                  CoverageSum, coverage_bounds)
    from algorithm.symbolic import formulas, verify_coordinates
    from algorithm.algebra import child_key, exact_parameters, PrefixTest, optimality_proof
else:
    from bounds import (updiv, pi_bounds, show_bracket, shape_guard,
                         CoverageSum, coverage_bounds)
    from symbolic import formulas, verify_coordinates
    from algebra import child_key, exact_parameters, PrefixTest, optimality_proof


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


def sqrt_floor(q, unit):
    """Floor(unit * sqrt(q)) for a nonnegative rational q."""
    return isqrt(q.numerator*unit*unit//q.denominator)


def nonnegative(a, b, c):
    """Exact sign test for a + b*sqrt(c) >= 0 with c > 0."""
    if b >= 0:
        return a >= 0 or b*b*c >= a*a
    return a >= 0 and a*a >= b*b*c


def geometry(source, digits):
    """Rebuild the exact original triangle, ignoring its plotted coordinates."""
    check(isinstance(source, dict) and set(source) in ({"sides"}, {"vertices"}), "Unexpected input shape")
    values = next(iter(source.values()))
    check(isinstance(values, list) and all(type(v) in (str, int, F) for v in values),
          "Input geometry must be an array of exact numbers or strings")
    if "sides" in source:
        sides = list(map(F, source["sides"]))
        a, b, c = sides
        check(min(sides) > 0 and 2*max(sides) < a+b+c, "Invalid sides")
        edge2 = [q*q for q in sides]
        s = (a+b+c)/2
        area2 = s*(s-a)*(s-b)*(s-c)
        r2 = area2/(s*s)
        parameters = [(F(0), r2/(s-v)**2) for v in sides]
        X, Y2 = (b*b+c*c-a*a)/(2*c), 4*area2/(c*c)

        def fits(i, x, y, radius, lower):
            sign = 1 if lower else -1
            if i == 2:
                return sign*(y-radius) >= 0
            if i == 1:
                u, v = -X*y-b*radius, x
            else:
                u, v = (X-c)*y-a*radius, c-x
            return nonnegative(sign*u, sign*v, Y2)

    else:
        raw = list(map(F, source["vertices"]))
        check(len(raw) == 6, "Need six coordinates")
        V = list(zip(raw[::2], raw[1::2]))
        ax, ay = V[0]
        det = (V[1][0]-ax)*(V[2][1]-ay) - (V[2][0]-ax)*(V[1][1]-ay)
        check(det != 0, "Degenerate vertices")
        area2 = det*det/4
        edge2, parameters = [], []
        for i, (x, y) in enumerate(V):
            ux, uy = V[i-1][0]-x, V[i-1][1]-y
            vx, vy = V[i-2][0]-x, V[i-2][1]-y
            edge2.append((ux-vx)**2+(uy-vy)**2)
            d = (ux*vx+uy*vy)/abs(det)
            parameters.append((-d, 1+d*d))

        def fits(i, x, y, radius, lower):
            a, b = V[i-2], V[i-1]
            h = (b[0]-a[0])*(y-a[1]) - (b[1]-a[1])*(x-a[0])
            if h*det < 0:
                return False
            diff = h*h-edge2[i]*radius*radius
            return diff >= 0 if lower else diff <= 0

    guard = shape_guard(edge2, area2, V if "vertices" in source else [(F(0),)])
    unit = 10**(digits+16+guard)
    if "vertices" in source:
        E = max(edge2)
        # Normalize the perimeter before integer rounding (also for tiny triangles).
        low = sum(sqrt_floor(q/E, unit) for q in edge2)
        r2 = det*det*unit*unit/E
        R2 = (r2/(low+3)**2, r2/low**2)
    else:
        R2 = (r2, r2)
    # Relative area bracket for arbitrarily small or large triangles.
    size = F(2)**((area2.numerator.bit_length()-area2.denominator.bit_length())//2)
    z = sqrt_floor(area2/(size*size), unit)
    area = (size*z/unit, size*(z+1)/unit)
    return unit, parameters, R2, area, fits, guard, edge2


def corner_ratios(parts, unit):
    """Interval enclosure of (tan(theta/2) + sec(theta/2))^2."""
    for a, b in parts:
        v = (a.numerator*unit)//a.denominator + sqrt_floor(b, unit)
        t0, t1 = max(0, v), v+2
        x = t0 + isqrt(unit*unit+t0*t0)
        y = t1 + isqrt(unit*unit+t1*t1)+1
        yield x*x//unit, updiv(y*y, unit)


def ranked_bends(ratios, unit, n, upper):
    """Run one endpoint heap without tracing any circle centers.

    Unlike the exact priority comparator, this uses no Descartes reflection.
    All updates are monotone in nonnegative inputs.
    """
    yield unit
    if n == 1:
        return
    heap = []

    def queue_triple(x, y, z):
        t = x*y+y*z+z*x
        v = isqrt(t)
        if upper and v*v < t:
            v += 1
        heappush(heap, (x+y+z+2*v, (x, y, z)))

    for key in ratios:
        heappush(heap, (key, (key, unit)))
    for ix in range(1, n):
        v, state = heappop(heap)
        yield v
        if ix+1 == n:
            return
        if len(state) == 2:
            ratio, old = state
            next_bend = updiv(ratio*v, unit) if upper else ratio*v//unit
            heappush(heap, (next_bend, (ratio, v)))
            queue_triple(0, old, v)
            queue_triple(0, old, v)
        else:
            x, y, z = state
            queue_triple(x, y, v)
            queue_triple(x, z, v)
            queue_triple(y, z, v)


def target_bounds(n, unit, parts, R2, area, pi):
    lo, hi = zip(*corner_ratios(parts, unit))
    small = ranked_bends(lo, unit, n, False)
    large = ranked_bends(hi, unit, n, True)
    s0 = s1 = 0
    U2, U3 = unit*unit, unit**3
    radii2 = []
    for _ in range(n):
        l, h = next(small), next(large)
        check(unit <= l <= h, "Endpoint heap inconsistency")
        s0 += U3//(h*h)
        s1 += updiv(U3, l*l)
        radii2.append((R2[0]*U2/(h*h), R2[1]*U2/(l*l)))
    S = R2[0]*s0/unit, R2[1]*s1/unit
    A = pi[0]*S[0], pi[1]*S[1]
    cov = A[0]/area[1], A[1]/area[0]
    return radii2, S, A, cov


def check_order(rows, parts, guard, exact, edge2, moments=None):
    """Replay graph choices. Exact replay reuses the radical comparison code."""
    root = (-3, -2, -1)
    frontier = {root}
    if exact:
        params, serial = exact_parameters(parts, guard), 0
        heap = [(0, root)]
        prefix = PrefixTest(edge2, params)
    for index, row in enumerate(rows):
        check(isinstance(row, dict) and type(row["id"]) is int and
              isinstance(row["contacts"], list) and all(type(v) is int for v in row["contacts"]),
              f"Invalid indices at disk {index}")
        ids = tuple(row["contacts"])
        check(row["id"] == index and ids in frontier, f"Bad gap or id at disk {index}")
        frontier.remove(ids)
        if exact:
            parent, expected = heappop(heap)
            prefix.examine(index, parent)
            if index and moments is not None:
                moments.add(parent)
            check(ids == expected, f"Exact priority mismatch at disk {index}")
        if index+1 == len(rows):
            break
        for j in range(3):
            child = ids[:j]+ids[j+1:]+(index,)
            frontier.add(child)
            if exact:
                serial += 1
                key = child_key(ids, j, parent, params, serial)
                heappush(heap, (key, child))
    return prefix.result(len(rows)) if exact else None


def geometry_witness(rows, fits, target, digits):
    """Use exact decimal center coordinates, multiplying each radius by 1-eps."""
    shrink = F(1, 10**(digits-3))
    scale, upper = 1-shrink, 1+shrink
    disks = []
    for i, row in enumerate(rows):
        x, y, r = (F(row[k]) for k in ("x", "y", "r"))
        check(r > 0, f"Nonpositive radius {i}")
        lo, hi = target[i]
        check((r*scale)**2 <= lo <= hi <= (r*upper)**2, f"Ranked radius mismatch {i}")
        for j in range(3):
            check(fits(j, x, y, r*scale, True), f"Witness outside triangle {i} on {j}")
            if -1-j in row["contacts"]:
                check(fits(j, x, y, r*upper, False), f"Missing wall tangency {i} on {j}")
        disks.append((x,y,r))
    # Finite decimal coordinates have a common denominator with few prime
    # factors. Clear it once, not once per pair, for exact integer comparisons.
    common = 1
    for triple in disks:
        for q in triple:
            common = lcm(common,q.denominator)
    D = shrink.denominator
    ints = []
    for i,(x,y,r) in enumerate(disks):
        x, y, r = int(x*common)*D, int(y*common)*D, int(r*common)
        contacts = rows[i]["contacts"]
        for j, (a,b,t) in enumerate(ints):
            d2 = (x-a)**2+(y-b)**2
            if d2 < ((r+t)*(D-1))**2:
                raise ValueError(f"Witness overlap {i}, {j}")
            if j in contacts and d2 > ((r+t)*(D+1))**2:
                raise ValueError(f"Missing tangency {i}, {j}")
        ints.append((x,y,r))
    return scale, sum(r*r for x,y,r in disks)*scale**2


def certificate(data):
    check(data["schema"] == "triangle-greedy-v1", "Unrecognized schema")
    check(data["status"] == "greedy_candidate", "Only greedy candidates are verified")
    n, digits, rows = data["n"], data["digits"], data["disks"]
    check(type(n) is int and n > 0 and isinstance(rows, list) and len(rows) == n, "Invalid disk count")
    check(type(digits) is int and digits >= 12, "Invalid precision")
    check(data["order"] in ("decimal","exact_radical"), "Unrecognized order mode")
    unit, parts, R2, area, fits, guard, edge2 = geometry(data["input"], digits)
    pi = pi_bounds(unit)
    radii, S, A, cov = target_bounds(n, unit, parts, R2, area, pi)
    exact = data["order"] == "exact_radical"
    moments = CoverageSum() if exact else None
    prefix = check_order(rows, parts, guard, exact, edge2, moments)
    check(data["prefix_certificate"] == prefix, "Prefix certificate mismatch")
    proof = optimality_proof(n, prefix)
    check(data["optimality_proof"] == proof, "Optimality scope mismatch")
    proven = bool(proof and proof["covers_requested_n"])
    replay = coverage_bounds(n,edge2,proven,digits,moments=moments) if exact else None
    check(data["coverage_bounds"] == replay, "Coverage bounds mismatch")
    if replay is not None:
        lo,hi = map(F,replay["ideal_greedy_coverage"])
        check(lo <= cov[1] and cov[0] <= hi, "Inconsistent greedy coverage brackets")
    scale, W = geometry_witness(rows, fits, radii, digits)
    witness = pi[0]*W/area[1], pi[1]*W/area[0]
    bounds = coverage_bounds(n,edge2,proven,digits,ideal=cov,witness=witness)
    coords = verify_coordinates(data, formulas(rows), edge2, parts, R2)
    for name, (l,h) in (("triangle_area",area), ("sum_r2",S), ("total_area",A), ("coverage",cov)):
        d = F(data[name])
        check(d*scale <= l <= h <= d*(2-scale), f"Reported {name} inconsistent with certified interval")
    dumped = json.dumps(data, sort_keys=True, separators=(",",":")).encode()
    return {
        "schema":"triangle-greedy-proof-v1", "input":data["input"], "n":n,
        "layout_sha256_canonical_json":hashlib.sha256(dumped).hexdigest(),
        "exact_priority_replayed":exact, "all_walls_and_pairs_checked":True,
        "witness":"Use the layout.json decimal centers as rationals. Multiply every printed radius by the exact factor below.",
        "rational_radius_factor":str(scale),
        "witness_area":show_bracket((pi[0]*W,pi[1]*W),digits),
        "greedy_sum_r2":show_bracket(S,digits),
        "greedy_area":show_bracket(A,digits),
        "greedy_coverage":show_bracket(cov,digits),
        "coverage_bounds":bounds,
        "prefix_certificate":prefix,
        "optimality_proof":proof,
        "ideal_greedy_optimal_within_proved_scope":bool(proof and proof["covers_requested_n"]),
        "ideal_greedy_optimal_by_prefix_theorem":bool(prefix and prefix["criterion_holds"]),
        "rational_witness_claimed_optimal":False,
        "symbolic_layout":coords,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("layout",type=Path)
    parser.add_argument("--compare",type=Path, help="check equality to an existing certificate")
    args = parser.parse_args()
    try:
        result = certificate(json.loads(args.layout.read_text(encoding="utf-8")))
        if args.compare:
            check(json.loads(args.compare.read_text(encoding="utf-8")) == result,
                  "Stored certificate does not match recomputation")
        print(json.dumps(result,indent=2))
    except (OSError, KeyError, ValueError, ArithmeticError, TypeError) as e:
        parser.error(str(e))


if __name__ == "__main__":
    main()

