#!/usr/bin/env python3
"""Greedy circle packing in a triangle. No general optimality claim.

python3 greedy.py --sides 3 4 5 -n 6 --out demo --certify
python3 greedy.py --vertices 0 0 5 0 3.2 2.4 -n 100 --out many
"""
from __future__ import annotations

import argparse
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from heapq import heappop, heappush
import json
from pathlib import Path
import time

from algorithm.bounds import shape_guard, CoverageSum, coverage_bounds
from algorithm.algebra import child_key, exact_parameters, PrefixTest, optimality_proof


def decimal(x):
    return D(x.numerator) / D(x.denominator)


def make_input(mode, data):
    """Exact input geometry. Fractions parse signed decimal and rational tokens."""
    if isinstance(data, (str, bytes, dict, set, frozenset)):
        raise ValueError("Provide the sides or coordinates as an ordered sequence of numbers.")
    raw = list(map(str, data))
    z = list(map(F, raw))
    if mode == "sides" and len(z) == 3:
        a, b, c = z
        s = sum(z)/2
        if min(z) <= 0 or max(z) >= s:
            raise ValueError("Side lengths must be positive with strict triangle inequalities.")
        area2 = s*(s-a)*(s-b)*(s-c)  # squared area
        x = (b*b + c*c - a*a)/(2*c)
        v = ((F(0), F(0)), (c, F(0)), (x, None))
        edge2 = tuple(w*w for w in z)
        tan = tuple((F(0), area2/(s*(s-w))**2) for w in z)
        orientation = 1
    elif mode == "vertices" and len(z) == 6:
        v = tuple(zip(z[::2], z[1::2]))
        x, y = v[0]
        det = (v[1][0]-x)*(v[2][1]-y) - (v[1][1]-y)*(v[2][0]-x)
        if det == 0:
            raise ValueError("The three vertices must not be collinear.")
        area2 = det*det/4
        orientation = 1 if det > 0 else -1
        edge2 = tuple((v[i-2][0]-v[i-1][0])**2 + (v[i-2][1]-v[i-1][1])**2
                      for i in range(3))
        tan = []
        for i in range(3):
            dot = (edge2[i-2]+edge2[i-1]-edge2[i])/2
            tan.append((-dot/abs(det), edge2[i-2]*edge2[i-1]/(det*det)))
    else:
        raise ValueError("Use three sides a b c or six coordinates Ax Ay Bx By Cx Cy.")

    # Extra precision for slivers and triangles translated far from the origin.
    guard = shape_guard(edge2, area2, v)
    return dict(mode=mode, raw=raw, vertices=v, edge2=edge2, area2=area2,
                orientation=orientation, tan=tan, guard=guard)


def setup(src):
    area = decimal(src["area2"]).sqrt()
    edges = [decimal(t).sqrt() for t in src["edge2"]]
    per = sum(edges)
    verts = [(decimal(x), decimal(y) if y is not None else 2*area/edges[2])
             for x, y in src["vertices"]]
    center = tuple(sum(p[i]*a for p, a in zip(verts, edges))/per for i in (0, 1))
    inward = []
    for i in range(3):
        u, v = verts[i-2], verts[i-1]
        k = src["orientation"]/edges[i]
        inward.append(((u[1]-v[1])*k, (v[0]-u[0])*k))
    ratios = []
    for a, b in src["tan"]:
        d = decimal(b).sqrt()
        # b-a^2=1 for the vertex representation, so avoid subtracting near ties.
        t = 1/(d-decimal(a)) if a < 0 else decimal(a)+d
        ratios.append((t+(1+t*t).sqrt())**2)
    return verts, area, center, 2*area/per, inward, ratios


def center_in_gap(ids, r, disks, I, R, vertices, inward):
    i, j, k = ids
    if k < 0:
        return I
    if j < 0:
        v = vertices[5+i+j]
        return tuple(v[l] + (r/R)*(I[l]-v[l]) for l in (0, 1))
    if i < 0:
        a, b = disks[j], disks[k]
        normal = inward[-1-i]
        f = (r/b[2]).sqrt()
        return tuple((1-f)*(a[l]-a[2]*normal[l]) + f*(b[l]-b[2]*normal[l])
                     + r*normal[l] for l in (0, 1))
    # Positive barycentric weights from the areas of the three subtriangles.
    radii = [disks[t][2] for t in ids]
    weights = []
    for m in range(3):
        a, b = radii[m-1], radii[m-2]
        weights.append((a*b*(a+b+r)).sqrt())
    total = sum(weights)
    return tuple(sum(w*disks[t][l] for w, t in zip(weights, ids))/total for l in (0, 1))


def construct(src, n, exact=False, moments=None):
    """Build the layout in the active Decimal context. No pairwise search here."""
    vertices, area, I, R, inward, ratios = setup(src)
    params = exact_parameters(src["tan"], src["guard"]) if exact else None
    one = D(1)
    prefix = PrefixTest(src["edge2"], params) if exact else None
    heap = [((one, 0), (-3, -2, -1), one)]
    disks, bends = [], []
    serial = 0
    for ix in range(n):
        key, ids, bend = heappop(heap)
        if exact:
            prefix.examine(ix, key)
            if ix and moments is not None:
                moments.add(key)
        r = R/bend
        x, y = center_in_gap(ids, r, disks, I, R, vertices, inward)
        disks.append((x, y, r, ids))
        bends.append(bend)
        if ix == n-1:
            break
        for drop in range(3):
            child = ids[:drop]+ids[drop+1:]+(ix,)
            i, j, _ = child
            if j < 0:
                value = bend * ratios[5+i+j]
            else:
                u, v = (0 if i < 0 else bends[i]), bends[j]
                value = u+v+bend + 2*(u*v+(u+v)*bend).sqrt()
            serial += 1
            priority = (child_key(ids, drop, key, params, serial)
                        if exact else (value, serial))
            heappush(heap, (priority, child, value))
    return vertices, area, disks, prefix.result(n) if exact else None


def pi_decimal(precision):
    """Machin's formula, evaluated with guard digits. Certification is separate."""
    def atan_inv(q):
        term = D(1)/q
        p = term
        for k in range(1, precision+2):
            term /= -q*q
            previous, p = p, p+term/(2*k+1)
            if p == previous:
                break
        return p
    return 16*atan_inv(5) - 4*atan_inv(239)


def solve(mode, data, n, digits=40, exact=True):
    if type(n) is not int or n < 1:
        raise ValueError("n must be a positive integer.")
    if type(digits) is not int or digits < 12:
        raise ValueError("Use at least 12 significant digits.")
    src = make_input(mode, data)
    precision = digits + 18 + src["guard"] + len(str(n))
    with localcontext() as ctx:
        ctx.prec = precision
        moments = CoverageSum() if exact else None
        vertices, area, disks, prefix = construct(src, n, exact, moments)
        proof = optimality_proof(n, prefix)
        bounds = coverage_bounds(n, src["edge2"], proof["covers_requested_n"],
                                 digits, moments=moments) if exact else None
        S = sum(r*r for x, y, r, ids in disks)
        total = pi_decimal(precision)*S
        coverage = total/area
        # Centers retain extra significant places to preserve small offsets.
        def coord(x):
            return format(x, f".{digits+src['guard']+4}g")
        def num(x):
            return format(x, f".{digits}g")
        return {
            "schema": "triangle-greedy-v1",
            "input": {mode: src["raw"]},
            "n": n, "digits": digits, "working_precision": precision,
            "status": "greedy_candidate",
            "order": "exact_radical" if exact else "decimal",
            "prefix_certificate": prefix,
            "optimality_proof": proof,
            "coverage_bounds": bounds,
            "metric": "sum_of_disk_areas",
            "coordinates": ("A=(0,0), B=(c,0), C_y>0; a=BC, b=CA, c=AB"
                            if mode == "sides" else "Input vertices in original order and coordinates"),
            "vertices": [[coord(x), coord(y)] for x, y in vertices],
            "boundary_ids": "-1=BC, -2=CA, -3=AB; disks numbered from 0",
            "triangle_area": num(area), "sum_r2": num(S),
            "total_area": num(total), "coverage": num(coverage),
            "disks": [dict(id=i, x=coord(x), y=coord(y), r=num(r), contacts=list(ids))
                      for i, (x, y, r, ids) in enumerate(disks)]
        }


def layout_svg(data):
    with localcontext() as ctx:
        ctx.prec = data["working_precision"]
        vertices = [(D(x), D(y)) for x, y in data["vertices"]]
        x0, x1 = min(x for x, y in vertices), max(x for x, y in vertices)
        y0, y1 = min(y for x, y in vertices), max(y for x, y in vertices)
        scale = min(970/(x1-x0), 600/(y1-y0))
        xmid, ymid = (x0+x1)/2, (y0+y1)/2
        def pos(x, y):
            return float(540+(D(x)-xmid)*scale), float(435-(D(y)-ymid)*scale)
        outline = " ".join("%.10g,%.10g" % pos(*v) for v in vertices)
        s = [
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 794" width="1080" height="794">',
            '<title>Greedy circle packing, numerical candidate</title>',
            '<rect width="1080" height="794" fill="#f5f5f1"/>',
            '<g font-family="system-ui,sans-serif" fill="#163d45">',
            f'<text x="52" y="52" font-size="28" font-weight="600">Greedy packing  /  {data["n"]} disks</text>',
            f'<text x="52" y="85" font-size="19">Total area {D(data["total_area"]):.12g}    ·    Coverage {100*D(data["coverage"]):.6f}%</text>',
            '<text x="1028" y="52" text-anchor="end" font-size="17">Numerical candidate</text>',
            f'<polygon points="{outline}" fill="white" stroke="#163d45" stroke-width="2" stroke-linejoin="round"/>']
        for row in data["disks"]:
            x, y = pos(row["x"], row["y"])
            r = float(scale*D(row["r"]))
            i = row["id"]
            color = "#147e80" if i == 0 else "#96d4cc"
            s.append(f'<circle cx="{x:.10g}" cy="{y:.10g}" r="{r:.10g}" fill="{color}" stroke="#164349" stroke-width="{min(.95, .20*r):.4g}"><title>#{i+1} r={row["r"]}</title></circle>')
            if r >= 13 and 5*len(str(i+1))+5 <= r:
                fill = "white" if i == 0 else "#163d45"
                s.append(f'<text x="{x:.10g}" y="{y+5:.10g}" text-anchor="middle" font-size="15" fill="{fill}">{i+1}</text>')
        s.append('</g></svg>')
        return "\n".join(s)+"\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument("--sides", nargs=3, metavar=("a", "b", "c"))
    modes.add_argument("--vertices", nargs=6, metavar=("Ax", "Ay", "Bx", "By", "Cx", "Cy"))
    parser.add_argument("-n", "--count", type=int, required=True)
    parser.add_argument("--digits", type=int, default=40, help="significant digits for output, default 40")
    choice = parser.add_mutually_exclusive_group()
    choice.add_argument("--exact-order", action="store_true", help="use exact algebraic priorities (default)")
    choice.add_argument("--decimal-order", action="store_true", help="faster approximate heap comparisons, no exact tie certificate")
    parser.add_argument("--certify", action="store_true", help="also verify exact order, greedy area bounds and a rational feasible packing (quadratic)")
    parser.add_argument("--out", type=Path, default=Path("greedy-output"), help="directory for layout.json and layout.svg")
    # Accept negative rational and scientific-notation coordinates as positionals.
    import sys
    argv = []
    for token in sys.argv[1:]:
        if token.startswith("-") and not token.startswith("--"):
            try:
                F(token)
                token = " "+token
            except (ValueError, ZeroDivisionError):
                pass
        argv.append(token)
    args = parser.parse_args(argv)
    if args.certify and args.decimal_order:
        parser.error("--certify requires the default exact ordering")
    mode = "sides" if args.sides else "vertices"
    try:
        start = time.perf_counter()
        data = solve(mode, args.sides or args.vertices, args.count, args.digits,
                     not args.decimal_order)
        print(f"Greedy candidate   N={data['n']}   area={data['total_area']}   coverage={data['coverage']}")
        print(f"Construction and numeric formatting took {time.perf_counter()-start:.6f} s")
        if data["optimality_proof"] is not None:
            prefix = data["optimality_proof"]
            print(f"Ideal greedy prefixes 1..{prefix['through_n']} covered by {prefix['proof']}")
            bounds = data["coverage_bounds"]
            print("Optimal coverage lies in", bounds["optimal_coverage"])
            print("Ideal greedy coverage gap is at most", bounds["ideal_greedy_gap_upper"])
        args.out.mkdir(exist_ok=True, parents=True)
        path = args.out/"layout.json"
        cert_path = args.out/"certificate.json"
        if cert_path.exists() and not args.certify:
            raise ValueError("This output contains a certificate. Choose another --out or use --certify.")
        if args.certify:
            from algorithm.verify import certificate
            start = time.perf_counter()
            result = certificate(data)
            elapsed = time.perf_counter()-start
        path.write_text(json.dumps(data, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
        (args.out/"layout.svg").write_text(layout_svg(data), encoding="utf-8")
        print(f"{path}   {args.out/'layout.svg'}")
        if args.certify:
            cert_path.write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
            print(f"Verification took {elapsed:.6f} s   {cert_path}")
            print("Greedy area bounds:", result["greedy_area"])
            print("Rational witness coverage gap is at most",
                  result["coverage_bounds"]["rational_witness_gap_upper"])
    except (ArithmeticError, ValueError, OSError) as e:
        parser.error(str(e))


if __name__ == "__main__":
    main()

