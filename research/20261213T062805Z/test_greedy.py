"""Regression suite. Run: python3 -B -m unittest -v test_greedy"""
import copy
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
import itertools
import json
from pathlib import Path
import random
import subprocess
import sys
import tempfile
import unittest
import xml.etree.ElementTree as ET

from greedy import layout_svg, solve
from algorithm.algebra import positive_root, sign, PrefixTest, exact_parameters, ATLAS_THROUGH
from algorithm.verify import certificate, pi_bounds

ROOT = Path(__file__).resolve().parent
PI_65 = D("3.14159265358979323846264338327950288419716939937510582097494459230")


class PackingTest(unittest.TestCase):
    def assert_bound(self, bracket, expected):
        l, h = map(D, bracket)
        self.assertTrue(l <= expected <= h, (l, expected, h))
        self.assertLessEqual(h-l, D("1e-40")*expected)

    def test_pi(self):
        lo, hi = pi_bounds(10**50)
        self.assertLess(lo, F(PI_65))
        self.assertGreater(hi, F(PI_65))
        self.assertLess(hi-lo, F(1,10**45))

    def test_one_two_three(self):
        with localcontext() as ctx:
            ctx.prec = 65
            for a, b, c in [(3,4,5),(9,9,12),(2,20,21),(13,14,15),(1,1,1)]:
                s = D(a+b+c)/2
                R = (s*(s-a)*(s-b)*(s-c)).sqrt()/s
                q = []
                for side in (a,b,c):
                    distance = ((s-side)**2+R*R).sqrt()
                    q.append((distance-R)/(distance+R))
                # After the second circle the three new gaps include the
                # next corner disk AND the two smaller line-bounded ones.
                third = max(q[0]**2, q[1], q[2], q[0]/(1+q[0].sqrt())**2)
                expected = [R,R*q[0],R*third]
                for n in (1,2,3):
                    d = solve("sides", (a,b,c), n)
                    witness = certificate(d)
                    area = PI_65 * sum(r*r for r in expected[:n])
                    self.assert_bound(witness["greedy_area"], area)
                    self.assertFalse(witness["rational_witness_claimed_optimal"])

    def test_equilateral(self):
        with localcontext() as ctx:
            ctx.prec = 64
            for n in (4,5,6,10):
                result = certificate(solve("sides", [6]*3, n))
                expected = PI_65*3*(D(4)/3+(n-4)*(1-D(3).sqrt()/2)**2)
                self.assert_bound(result["greedy_area"], expected)

            for n in (11,12,13):
                result = certificate(solve("sides", [1]*3, n))
                expected = PI_65/12*(D(4)/3+6/(1+D(3).sqrt())**4+D(n-10)/81)
                self.assert_bound(result["greedy_area"], expected)
                self.assertTrue(result["ideal_greedy_optimal_within_proved_scope"])
                self.assertFalse(result["ideal_greedy_optimal_by_prefix_theorem"])

    def test_345_and_all_gap_kinds(self):
        d = solve("sides", ["3","4","5"], 6)
        self.assertEqual(d["disks"][0]["r"], "1")
        self.assertTrue(d["total_area"].startswith("4.8699884551269236334028202619468386651"))
        cc = certificate(d)
        self.assertLess(D(cc["witness_area"][1]), D(cc["greedy_area"][0]))
        self.assertTrue(cc["exact_priority_replayed"])
        all_disks = solve("vertices", [0,0,5,0,"16/5","12/5"], 100)
        self.assertEqual({sum(i < 0 for i in row["contacts"]) for row in all_disks["disks"]}, {0,1,2,3})
        self.assertTrue(all_disks["coverage"].startswith("0.95939348630607512114"))
        certificate(all_disks)
        root = ET.fromstring(layout_svg(all_disks))
        self.assertEqual(len(root.findall(".//{http://www.w3.org/2000/svg}circle")), 100)

    def test_rigid_motions_and_permutations(self):
        expected = solve("sides", [3,4,5], 40)
        for vv in itertools.permutations([(-5,6),(-1,6),(-1,9)]):
            values = list(itertools.chain.from_iterable(vv))
            d = solve("vertices", values, 40)
            certificate(d)
            self.assertEqual(D(d["total_area"]), D(expected["total_area"]))
            self.assertEqual([D(x["r"]) for x in d["disks"]], [D(x["r"]) for x in expected["disks"]])

    def test_near_tie_requires_exact_decision(self):
        # At 12 significant digits decimal priority rounds A and B to a tie.
        # Even the 160-bit exact heap filter has to fall back to algebra.
        sides = ["1","1."+"0"*105+"1","1.1"]
        exact = solve("sides", sides, 2, digits=12)
        approximate = solve("sides", sides, 2, digits=12, exact=False)
        self.assertEqual(exact["disks"][1]["contacts"], [-3,-2,0])
        self.assertEqual(approximate["disks"][1]["contacts"], [-3,-1,0])
        self.assertTrue(certificate(exact)["exact_priority_replayed"])
        self.assertFalse(certificate(approximate)["exact_priority_replayed"])
        approximate["order"] = "exact_radical"
        with self.assertRaisesRegex(ValueError, "priority mismatch"):
            certificate(approximate)

    def test_cached_bend_powers(self):
        p, *_ = exact_parameters([(F(0),F(2)),(F(0),F(3)),(F(0),F(7))])
        values = [1]
        for _ in range(41):
            values.append(values[-1]*p.lam*p.lam)
        for k in (40,1,9,17,21,38,0,20,40):
            self.assertEqual(sign(p.factor(k)+-values[k]),0)

    def test_dependent_radicals(self):
        a = positive_root(F(2),0)
        b = positive_root(F(8),1)
        c = positive_root(3 + 2*a, 2)
        self.assertEqual(sign(a+a+-b), 0)
        self.assertEqual(sign(c+-a+-1), 0)
        self.assertEqual(sign(c+-a+-1+F(1,10**100)), 1)
        self.assertEqual(sign(c+-a+-1+F(-1,10**100)), -1)

    def test_prefix_certificate_edge(self):
        # For sides t,1,1 near this threshold the first five choices are
        # the incircle followed by the small-angle corner chain. The exact
        # predicate is ((2+t)^4-(2-t)^4)^2*(2+t)^2 <= 3*(2-t)^8.
        unit = 10**108
        def qualifies(k):
            a, b = 2*unit+k, 2*unit-k
            return ((a**4-b**4)*a)**2 <= 3*unit**2*b**8
        lo, hi = 0, unit//3
        while hi-lo > 1:
            m = (lo+hi)//2
            if qualifies(m):
                lo = m
            else:
                hi = m
        self.assertTrue(qualifies(lo))
        self.assertFalse(qualifies(hi))
        # The input spacing is far below both 12-digit output and the
        # 160-bit fast filter, so both cases exercise exact radical comparison.
        for k, expected in ((lo,True),(hi,False)):
            d = solve("sides", [F(k,unit),1,1], 5, 12)
            p = d["prefix_certificate"]
            self.assertEqual(p["width"]["criterion_holds"], expected)
            self.assertEqual(p["width"]["through_n"], 5 if expected else 4)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
            with localcontext() as ctx:
                ctx.prec = 170
                h = ((D(unit)/k)**2-D(".25")).sqrt()
                e = solve("vertices", [0,0,1,0,"1/2",h], 5, 12)
                self.assertEqual(e["prefix_certificate"],p)
                certificate(e)
        forged = copy.deepcopy(d)
        forged["prefix_certificate"]["width"]["criterion_holds"] = True
        with self.assertRaisesRegex(ValueError, "Prefix"):
            certificate(forged)
        self.assertIsNone(solve("sides",[1,100,100],5,exact=False)["prefix_certificate"])

    def test_prefix_exact_equality(self):
        from types import SimpleNamespace
        params = exact_parameters([(0,F(3)),(0,F(4)),(0,F(5))])
        test = PrefixTest([F(9),F(16),F(25)],params)
        # Synthetic algebraic bend exactly on the threshold, plus perturbations.
        for shift in (0, -1, 1):
            q = 1 + positive_root(F(3),1)*F(5,12) + F(shift,10**250)
            key = SimpleNamespace(lo=0,hi=10**100, exact_value=lambda: q)
            self.assertEqual(test.passes_width(key),shift<=0)
            q = F(25,12) + F(shift,10**250)
            self.assertEqual(test.passes_chain(key),shift<=0)
            q = F(4) + F(shift,10**250)
            self.assertEqual(test.passes_quarter(key),shift<=0)
            q = F(5) + F(shift,10**250)
            self.assertEqual(test.passes_fifth(key),shift<=0)
            q = F(6) + F(shift,10**250)
            self.assertEqual(test.passes_sixth(key),shift<=0)
            q = F(8) + F(shift,10**250)
            self.assertEqual(test.passes(key),shift<=0)
        d = solve("sides",[1,100,100],349)
        self.assertEqual(d["prefix_certificate"]["width"]["through_n"],63)
        self.assertEqual(d["prefix_certificate"]["chain"]["through_n"],74)
        self.assertEqual(d["prefix_certificate"]["quarter"]["through_n"],139)
        self.assertEqual(d["prefix_certificate"]["fifth"]["through_n"],205)
        self.assertEqual(d["prefix_certificate"]["sixth"]["through_n"],264)
        self.assertEqual(d["prefix_certificate"]["through_n"],348)
        self.assertEqual(d["optimality_proof"]["through_n"],max(ATLAS_THROUGH,348))
        self.assertEqual(d["status"],"greedy_candidate")

    def test_chain_criterion(self):
        # One sharp vertex. Its corner ratio is exactly (2-t)/(2+t).
        # At t=26/37 and n=2 this gives precisely 12/25.
        for bump in (-1,0,1):
            side=F(26,37)+F(bump,10**110)
            d=solve("sides",[side,1,1],2,12)
            self.assertEqual(d["prefix_certificate"]["chain"]["criterion_holds"],bump<=0)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
        unit=10**110
        n=15
        def qualifies(k):
            return 25*(2*unit-k)**(n-1) >= 12*(2*unit+k)**(n-1)
        lo,hi=0,unit//4
        while hi-lo>1:
            m=(lo+hi)//2
            if qualifies(m):
                lo=m
            else:
                hi=m
        for k in (lo,hi):
            d=solve("sides",[F(k,unit),1,1],n,12)
            self.assertEqual(d["prefix_certificate"]["chain"]["through_n"],n if k==lo else n-1)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
        d["prefix_certificate"]["chain"]["criterion_holds"]=True
        with self.assertRaisesRegex(ValueError,"Prefix"):
            certificate(d)

    def test_quarter_criterion(self):
        # Sides 5,5,6 give the two equal base-angle circles, then g_4=R/4.
        for shift in (-1,0,1):
            d=solve("sides",[5,5,F(6)+F(shift,10**110)],4,12)
            self.assertEqual(d["prefix_certificate"]["quarter"]["criterion_holds"],shift<=0)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
            self.assertTrue(certificate(d)["ideal_greedy_optimal_within_proved_scope"])
        e=solve("vertices",[0,0,6,0,3,4],5,12)
        self.assertEqual(e["prefix_certificate"]["quarter"]["through_n"],4)
        self.assertEqual(e["prefix_certificate"]["quarter"]["proof"],"endcap/QUARTER.md")
        certificate(e)
        # Resolve a threshold beyond the finite census, far below output precision.
        unit=10**110
        n=max(15,ATLAS_THROUGH+1)
        def qualifies(k):
            return 4*(2*unit-k)**(n-1) >= (2*unit+k)**(n-1)
        lo,hi=0,unit//4
        while hi-lo>1:
            m=(lo+hi)//2
            if qualifies(m):
                lo=m
            else:
                hi=m
        for k in (lo,hi):
            d=solve("sides",[F(k,unit),1,1],n,12)
            self.assertEqual(d["prefix_certificate"]["quarter"]["through_n"],n if k==lo else n-1)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
            self.assertTrue(d["optimality_proof"]["covers_requested_n"])
        d["prefix_certificate"]["quarter"]["criterion_holds"]=True
        with self.assertRaisesRegex(ValueError,"Prefix"):
            certificate(d)

    def test_fifth_criterion(self):
        # Sides 3,3,4 have two base-angle circles larger than R/5
        # and an apex circle exactly R/5. The two next ratios are <1/5.
        for shift in (-1,0,1):
            d=solve("sides",[3,3,F(4)+F(shift,10**110)],4,12)
            self.assertEqual(d["prefix_certificate"]["fifth"]["criterion_holds"],shift<=0)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
            self.assertTrue(certificate(d)["ideal_greedy_optimal_within_proved_scope"])
        self.assertEqual(d["prefix_certificate"]["fifth"]["proof"],"search/TFIFTH.md")
        # For a short base k/U the main ratio is q=(2U-k)/(2U+k).
        # Near q^14=1/5 the first two pairs of side circles also exceed
        # R/5. Check their count by rational bounds on sqrt(q).
        unit=10**110
        def qualifies(k):
            return 5*(2*unit-k)**14 >= (2*unit+k)**14
        lo,hi=0,unit//4
        while hi-lo>1:
            m=(lo+hi)//2
            if qualifies(m):
                lo=m
            else:
                hi=m
        for k in (lo,hi):
            q=F(2*unit-k,2*unit+k)
            self.assertTrue(F(944,1000)**2 < q < F(945,1000)**2)
            self.assertGreater(q**2/(1+F(945,1000))**2, F(1,5))
            self.assertLess(q**3/(1+F(944,1000))**2, F(1,5))
            d=solve("sides",[F(k,unit),1,1],19,12)
            self.assertEqual(d["prefix_certificate"]["fifth"]["through_n"],19 if k==lo else 18)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
            self.assertTrue(d["optimality_proof"]["covers_requested_n"])
        d["prefix_certificate"]["fifth"]["criterion_holds"]=True
        with self.assertRaisesRegex(ValueError,"Prefix"):
            certificate(d)

    def test_sixth_criterion(self):
        # In 7,7,10 two corner strands contribute two larger disks each.
        # The remaining corner has sin(A/2)=5/7 and radius R/6.
        for shift in (-1,0,1):
            d=solve("sides",[7,7,F(10)+F(shift,10**110)],6,12)
            self.assertEqual(d["prefix_certificate"]["sixth"]["criterion_holds"],shift<=0)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
            self.assertTrue(certificate(d)["ideal_greedy_optimal_within_proved_scope"])
        self.assertEqual(d["prefix_certificate"]["sixth"]["proof"],"apex/SIXTH.md")
        # At q^14=1/6 three pairs of side disks and both base corners
        # contribute above the threshold. Test two adjacent rational inputs.
        unit=10**110
        def qualifies(k):
            return 6*(2*unit-k)**14 >= (2*unit+k)**14
        lo,hi=0,unit//4
        while hi-lo>1:
            m=(lo+hi)//2
            if qualifies(m):
                lo=m
            else:
                hi=m
        for k in (lo,hi):
            q=F(2*unit-k,2*unit+k)
            self.assertTrue(F(938,1000)**2 < q < F(939,1000)**2)
            self.assertGreater(q**3/(1+F(939,1000))**2,F(1,6))
            self.assertLess(q**4/(1+F(938,1000))**2,F(1,6))
            d=solve("sides",[F(k,unit),1,1],23,12)
            self.assertEqual(d["prefix_certificate"]["sixth"]["through_n"],23 if k==lo else 22)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"])
            self.assertTrue(d["optimality_proof"]["covers_requested_n"])
        d["prefix_certificate"]["sixth"]["criterion_holds"]=True
        with self.assertRaisesRegex(ValueError,"Prefix"):
            certificate(d)

    def test_eighth_criterion(self):
        # For 9,9,14 the apex has ratio 1/8 and both base ratios are 1/2.
        # Exactly three disks reach 1/8 together. They move in opposite directions.
        for shift,through in ((-1,10),(0,12),(1,11)):
            d=solve("sides",[9,9,F(14)+F(shift,10**110)],12,12)
            self.assertEqual(d["prefix_certificate"]["through_n"],through)
            self.assertEqual(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"],shift==0)
            self.assertTrue(certificate(d)["ideal_greedy_optimal_within_proved_scope"])
        self.assertEqual(d["prefix_certificate"]["proof"],"apex/EIGHTH.md")
        # At q^14=1/8 five pairs of side disks and both base corners
        # contribute above the threshold. Test two adjacent rational inputs.
        unit=10**110
        def qualifies(k):
            return 8*(2*unit-k)**14 >= (2*unit+k)**14
        lo,hi=0,unit//4
        while hi-lo>1:
            m=(lo+hi)//2
            if qualifies(m):
                lo=m
            else:
                hi=m
        for k in (lo,hi):
            q=F(2*unit-k,2*unit+k)
            self.assertTrue(F(928,1000)**2 < q < F(929,1000)**2)
            self.assertGreater(q**5/(1+F(929,1000))**2,F(1,8))
            self.assertLess(q**6/(1+F(928,1000))**2,F(1,8))
            d=solve("sides",[F(k,unit),1,1],27,12)
            self.assertEqual(d["prefix_certificate"]["through_n"],27 if k==lo else 26)
            self.assertEqual(certificate(d)["ideal_greedy_optimal_by_prefix_theorem"],qualifies(k))
            self.assertEqual(d["optimality_proof"]["covers_requested_n"],qualifies(k) or ATLAS_THROUGH>=27)
        d["prefix_certificate"]["criterion_holds"]=True
        with self.assertRaisesRegex(ValueError,"Prefix"):
            certificate(d)

    def test_exact_proof_scope(self):
        for n in (11,12,13,ATLAS_THROUGH+1):
            d=solve("sides",[1,1,1],n,12)
            self.assertEqual(d["prefix_certificate"]["through_n"],10)
            proof=d["optimality_proof"]
            self.assertEqual(proof["through_n"],min(n,ATLAS_THROUGH))
            self.assertEqual(proof["atlas_proof"],"atlas/THIRTEEN.md")
            self.assertTrue((ROOT/proof["atlas_proof"]).is_file())
            self.assertEqual(proof["covers_requested_n"],n<=ATLAS_THROUGH)
            self.assertEqual(certificate(d)["ideal_greedy_optimal_within_proved_scope"],n<=ATLAS_THROUGH)
        d["optimality_proof"]["through_n"]+=1
        with self.assertRaisesRegex(ValueError,"Optimality"):
            certificate(d)
        self.assertIsNone(solve("sides",[1,1,1],2,exact=False)["optimality_proof"])

    def test_coverage_bounds(self):
        # Loss is additive as a fraction of triangle area. The wall estimate
        # improves both the power and the odd bound for these two shapes.
        for sides,n,rule in [([3,4,5],100,"wall_upper"),([1,100,100],500,"wall_upper")]:
            d=solve("sides", sides, n, 35)
            self.assertFalse(d["optimality_proof"]["covers_requested_n"])
            oracle=certificate(d)
            for estimates in (d["coverage_bounds"],oracle["coverage_bounds"]):
                lo,hi=map(F,estimates["optimal_coverage"])
                gl,gu=map(F,estimates["ideal_greedy_coverage"])
                self.assertEqual(lo,gl)
                self.assertLessEqual(lo,F(oracle["greedy_coverage"][1]))
                self.assertGreaterEqual(gu,F(oracle["greedy_coverage"][0]))
                self.assertGreater(hi,gu)
                self.assertLess(hi,F(2*n,2*n+1))
                self.assertEqual(hi,F(estimates[rule]))
                self.assertGreaterEqual(F(estimates["ideal_greedy_gap_upper"]),hi-gu-F(1,10**36))
                with localcontext() as c:
                    c.prec=80
                    a,b,r=map(D,sides)
                    p=a+b+r
                    A=(p*(p-2*a)*(p-2*b)*(p-2*r)).sqrt()/4
                    shape=PI_65*(a**3+b**3+r**3)/(48*A*D(n)*D(n).sqrt())
                    direct=1/(1+D(1)/(2*n)+shape/p)
                    cap=(4*PI_65*A/D(oracle["greedy_coverage"][1])).sqrt()
                    tightened=1/(1+D(1)/(2*n)+shape/min(p,cap))
                    odd=D(estimates["odd_upper"])
                    self.assertLess(odd,direct)
                    self.assertLess(abs(odd-tightened),D("1e-35"))
                    x=p**2/(4*PI_65*A*n)
                    wall_ref=1-D(".132")*x**(D(87)/163)-D(".016")*x**(D(125)/163)
                    wall=D(estimates["wall_upper"])
                    self.assertGreaterEqual(wall,wall_ref)
                    self.assertLess(wall-wall_ref,D("1e-35"))
                    self.assertLess(wall,min(odd,D(estimates["power_upper"])))
                    self.assertIn("radial/WALL.md", estimates["proofs"])
            d["coverage_bounds"]["ideal_greedy_gap_upper"]="0"
            with self.assertRaisesRegex(ValueError,"Coverage bounds"):
                certificate(d)
        d=solve("sides",[3,4,5],6)
        self.assertEqual(d["coverage_bounds"]["ideal_greedy_gap_upper"],"0")
        b=certificate(d)["coverage_bounds"]
        self.assertEqual(b["ideal_greedy_gap_upper"],"0")
        self.assertGreater(F(b["rational_witness_gap_upper"]),0)
        self.assertLess(F(b["rational_witness_coverage"][1]),F(b["optimal_coverage"][0]))
        self.assertIsNone(solve("sides",[3,4,5],100,exact=False)["coverage_bounds"])

    def test_profile_power_floor(self):
        from algorithm.bounds import UNIT, profile_upper
        for n in (1,2,3,10,10**4,10**25,10**120):
            k=(1-profile_upper(n))*UNIT*25/2
            self.assertEqual(k.denominator,1)
            a=int(k)
            self.assertLessEqual(a**500*n**271,UNIT**500)
            self.assertGreater((a+1)**500*n**271,UNIT**500)

    def test_wall_radical_bounds(self):
        from algorithm.bounds import UNIT, wall_upper, wall_power_floor
        for k in (0, 1, UNIT//1000, UNIT-1, UNIT, UNIT+1, 4*UNIT-1, 4*UNIT):
            for p in (87,125):
                h=wall_power_floor(k,p)
                self.assertLessEqual(h**163,k**p*UNIT**(163-p))
                self.assertGreater((h+1)**163,k**p*UNIT**(163-p))
        e=F(1,10**100)
        for lo,hi in ((4-e,4-e),(4-e,4+e),(F(4),F(4)),(4+e,4+e)):
            self.assertEqual(wall_upper(lo,hi),1/lo)
        self.assertEqual(wall_upper(F(1),F(1)),F(213,250))
        self.assertEqual(wall_upper(e,e),1)
        d=solve("sides",[1,100,100],13)
        b=d["coverage_bounds"]
        self.assertLess(F(b["wall_upper"]),F(1,4))
        self.assertEqual(certificate(d)["coverage_bounds"]["wall_upper"],b["wall_upper"])
        b["wall_upper"]="0"
        with self.assertRaisesRegex(ValueError,"Coverage bounds"):
            certificate(d)

    def test_extreme_inputs(self):
        big = 10**120
        for mode, data in [
            ("vertices",[-3,2, -4,"-99/11", 1,"2/3"]),
            ("vertices",[big,big,big+4,big,big,big+3]),
            ("vertices",[0,0,1,1,2,"2."+"0"*97+"1"]),
            ("sides",[1,1,"1."+"9"*125]),
            ("sides",["1e-130",1,1]),
            ("sides",["3e+350","4e+350","5e+350"]),
            ("sides",["3e-350","4e-350","5e-350"]),
        ]:
            with self.subTest(mode=mode):
                d = solve(mode, data, 8, 24)
                out = certificate(d)
                self.assertGreater(D(out["witness_area"][0]), 0)
                self.assertLess(D(out["greedy_coverage"][1]), 1)
                ET.fromstring(layout_svg(d))

    def test_random_vertices(self):
        rng = random.Random(20261213)
        for _ in range(20):
            a, b = rng.randrange(1,100), rng.randrange(1,100)
            c = rng.randrange(-200,200)
            vertices = [0,0,a,0,c,b]
            exact = solve("vertices", vertices, 32)
            ordinary = solve("vertices", vertices, 32, 50, exact=False)
            cert = certificate(exact)
            self.assert_bound(cert["greedy_area"], D(ordinary["total_area"]))

    def test_reject_bad_shapes_and_counts(self):
        for mode, shape in [
            ("sides",[0,1,1]), ("sides",[1,2,3]), ("sides",[1,2,9]),
            ("sides",[1,1,"inf"]), ("sides",[1,"NaN",1]), ("sides",[-2,2,2]),
            ("vertices", [0,0,1,1,2,2]), ("vertices",[1,1,1,1,1,2]),
        ]:
            with self.assertRaises(ValueError):
                solve(mode,shape,2)
        for n in (-1,0,1.5,True):
            with self.assertRaises(ValueError):
                solve("sides", [3,4,5], n)

    def test_reject_forgery(self):
        base = solve("sides", [3,4,5], 6)
        for key, value in (("x","0"), ("r","50"), ("contacts",[-3,-2,0])):
            d = copy.deepcopy(base)
            d["disks"][-1][key] = value
            with self.assertRaises(ValueError):
                certificate(d)
        base["total_area"] = "5.01"
        with self.assertRaises(ValueError):
            certificate(base)

    def test_symbolic_coordinate_verifier(self):
        from algorithm.verify import geometry
        from algorithm.symbolic import formulas, verify_coordinates
        d = solve("sides", [3,4,5], 100)
        _, parts, R2, _, _, _, edges = geometry(d["input"], d["digits"])
        expr = formulas(d["disks"])
        report = verify_coordinates(d,expr,edges,parts,R2)
        self.assertEqual(len(report["formulas"]), 100)
        expr[-1]["coefficients"][-1] += 1
        with self.assertRaisesRegex(ArithmeticError, "Coordinate"):
            verify_coordinates(d,expr,edges,parts,R2)

    def test_cli_input_and_replay(self):
        with tempfile.TemporaryDirectory() as d:
            command = [sys.executable, "-B", str(ROOT/"greedy.py"), "--vertices",
                       "-1e-4", "0", "3", "-5/2", "1", "4", "-n", "6",
                       "--out", d, "--certify"]
            subprocess.run(command, check=True, timeout=15, capture_output=True)
            path = Path(d)
            self.assertTrue((path/"layout.svg").exists())
            q = subprocess.run([sys.executable, "-B", str(ROOT/"algorithm"/"verify.py"),
                                str(path/"layout.json"), "--compare", str(path/"certificate.json")],
                               check=True, timeout=15, capture_output=True)
            self.assertEqual(json.loads(q.stdout)["n"], 6)

    def test_large_n(self):
        data = solve("sides",[3,4,5], 10000, 20)
        self.assertEqual(len(data["disks"]), 10000)
        rr = [D(d["r"]) for d in data["disks"]]
        self.assertTrue(all(a >= b > 0 for a,b in zip(rr,rr[1:])))
        self.assertLess(D(data["coverage"]), 1)
        self.assertGreater(D(data["coverage"]), D(".97"))


if __name__ == "__main__":
    unittest.main()

