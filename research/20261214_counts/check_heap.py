"""Independent count using the earlier exact greedy priority queue.
The earlier atlas and the new threshold proofs are not assumed in this test.
"""
from pathlib import Path
from heapq import heappush, heappop
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'20261213T062805Z'))
from greedy import make_input
from algorithm.algebra import child_key, exact_parameters, PrefixTest

def counts(sides):
    src=make_input("sides",sides)
    pars=exact_parameters(src['tan'],src['guard'])
    test=PrefixTest(src['edge2'],pars)
    heap=[(None,(-3,-2,-1))]
    n9=n160=serial=0
    while heap:
        key, ids=heappop(heap)
        if key is not None and not test.at_most(key,160):
            break
        n160+=1
        if key is None or test.at_most(key,9):
            n9+=1
        for i in range(3):
            serial+=1
            child=ids[:i]+ids[i+1:]+(n160-1,)
            heappush(heap,(child_key(ids,i,key,pars,serial),child))
    return n9,n160

if __name__=='__main__':
    if not __debug__: raise SystemExit("Please remove -O")
    for sides,expected in [
        ((1,1,1),(13,415)), ((32,33,33),(11,401)), ((3,4,5),(11,477)),
        ((2,3,4),(14,552)), ((1,10,10),(40,1785)), ((1,100,100),(384,16610))]:
        a,b=counts(sides)
        assert (a,b)==expected
        print(f'PASS {sides} | R/9: {a} | max(13, count): {max(13,a)} | R/160: {b}')

