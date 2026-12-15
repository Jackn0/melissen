"""Reproduce adjacent covered and uncovered examples without modifying the archive."""
from pathlib import Path
import sys
from fractions import Fraction as F

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from greedy import solve
from algorithm.verify import certificate
from validation.challenge import audit


def need(cond, problem):
    if not cond:
        raise ValueError(problem)


def examine(sides, last):
    previous = None
    for n in (last, last+1):
        d=solve("sides",sides,n)
        c=certificate(d)
        expected=(n==last)
        need(c["ideal_greedy_optimal_within_proved_scope"] is expected,(sides,n))
        need(c["optimality_proof"]["through_n"]==last,"wrong endpoint")
        need(not c["rational_witness_claimed_optimal"],"wrong witness scope")
        if previous is not None:
            need(previous==d['disks'][:-1],"changed prefix")
        previous=d["disks"]
        a=audit(d,factor=F(c["rational_radius_factor"]))
        l,h=map(F,a['greedy_sum_r2'])
        lo,hi=map(F,c['greedy_sum_r2'])
        need(a["status"]=="no_strict_gain" and lo<=l<=h<=hi,"witness or independent bounds")
        b=c["coverage_bounds"]
        need((F(b["ideal_greedy_gap_upper"])==0) is expected,"wrong bound scope")
        print('sides',*sides,'n',n,'covered',expected,'g_n/R >= 1/8',c["ideal_greedy_optimal_by_prefix_theorem"])
        print('last radius (rounded)',d["disks"][-1]["r"])
        print('greedy area',*c["greedy_area"])
        print('greedy coverage',*c["greedy_coverage"])
        print('optimal coverage',*b["optimal_coverage"])
        print('maximum possible additive coverage loss',b["ideal_greedy_gap_upper"])
        print('PASS pairs',a["all_pairs"],'scaled witness feasible, bounds nested')


if __name__=="__main__":
    for s,n in [((1,1,1),13),((3,4,5),13),((1,100,100),348)]:
        examine(s,n)
    print("PASS. Uncovered means unknown, not a strict improvement.")
