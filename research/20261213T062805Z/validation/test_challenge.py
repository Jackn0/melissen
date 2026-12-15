"""Tests for the independent strict-advantage verifier, including a cross-comparison."""
from fractions import Fraction as F
from pathlib import Path
import random, unittest
from validation.challenge import audit,read,setup,sum_squares
from algorithm.verify import certificate,geometry,target_bounds
from greedy import make_input
from algorithm.bounds import pi_bounds
ROOT=Path(__file__).resolve().parents[1]

def sample(n=1):
    return dict(input=dict(sides=[3,4,5]),disks=[dict(x=3,y=1,r=1) for _ in range(n)])

class Challenge(unittest.TestCase):
    def test_eq(self):
        result=audit(sample())
        self.assertEqual(result["status"],"no_strict_gain")
        self.assertEqual(result["certified_gain_lower"],"0")
        self.assertEqual(result["greedy_sum_r2"],["1","1"])

    def test_reject(self):
        with self.assertRaisesRegex(ValueError,"Overlapping"):audit(sample(2))
        for row in [dict(x=3,y=1,r="1.00000000000000000000000000000001"),
                    dict(x=3,y=1,r=0),dict(x=3,y=-2,r=1),dict(x=4,y=1,r=1)]:
            d=sample();d["disks"]=[row]
            with self.assertRaises(ValueError):audit(d)
        for bad in [dict(sides=[3,4,7]),dict(vertices=[0,0,1,1,2,2]),
                    dict(sides="345"), dict(vertices="004003"), dict(sides={"3":0,"4":0,"5":0})]:
            d=sample();d["input"]=bad
            with self.assertRaises(ValueError):audit(d)
            with self.assertRaises(ValueError):geometry(bad,40)
            with self.assertRaises(ValueError):make_input(*next(iter(bad.items())))
        with self.assertRaises(ValueError):geometry(dict(sides=[True,1,1]),40)
        import json
        for field,wrong in (("id",False),("contacts",[-3,-2,-1.0])):
            d=json.loads((ROOT/"algorithm/demo-345/layout.json").read_text())
            d["disks"][0][field]=wrong
            with self.assertRaisesRegex(ValueError,"Invalid indices"):certificate(d)

    def test_tangent(self):
        for pts in ([0,0,4,0,0,3],[0,3,4,0,0,0]):
            p=dict(input=dict(vertices=pts),disks=[dict(x=1,y=1,r=1),dict(x="9/4",y="1/4",r="1/4")])
            self.assertEqual(audit(p)["status"],"no_strict_gain")
        p=dict(input=dict(sides=[3,4,5]),disks=[dict(x=2,y="1/2",r="1/2"),dict(x=3,y="1/2",r="1/2")])
        self.assertTrue(audit(p)["feasible"])

    def test_examples(self):
        for tag in ("345","12","13","100","prefix"):
            b=ROOT/"algorithm"/("demo-"+tag)
            saved=read(b/"certificate.json")
            r=audit(read(b/"layout.json"),factor=F(saved["rational_radius_factor"]))
            a,c=map(F,r["greedy_sum_r2"])
            lo,hi=map(F,saved["greedy_sum_r2"])
            self.assertTrue(lo<=a<=c<=hi)
            self.assertEqual(r["status"],"no_strict_gain")
            print("PASS",tag,"pairs",r["all_pairs"],"greedy interval nested, rational witness feasible")

    def test_independent_radii(self):
        rng=random.Random(52805)
        shapes=[{"sides":[1,1,1]},{"sides":[1,10**24,10**24]},
                {"vertices":[0,0,1,0,2,"1e-60"]},{"vertices":[0,0,"1e-300",0,0,"1e-300"]}]
        for i in range(100):
            a,b=rng.randint(1,100),rng.randint(1,100)
            shapes.append({"sides":[a,b,rng.randint(abs(a-b)+1,a+b-1)]})
            shapes.append({"vertices":[-a,b,0,b,rng.randint(-200,200),-1]})
        for source in shapes:
            n=rng.randint(1,150)
            scale=10**55
            _,R2,q=setup(source,scale)
            a,b=(R2[int(u)]*sum_squares(n,scale,q,u)/scale**2 for u in (False,True))
            unit,parts,ref,area,*_=geometry(source,80)
            _,(l,h),_,_=target_bounds(n,unit,parts,ref,area,pi_bounds(unit))
            self.assertLessEqual(max(a,l),min(b,h))
            self.assertTrue(0<a<=b)
        print("PASS",len(shapes),"direct-radius vs inverse-radius intervals")
if __name__=="__main__":
    unittest.main()
