"""List irreducible rooted cores. Uses the previously supplied independent graph census."""
import sys
from pathlib import Path
from itertools import combinations
from json import dumps
REPO = Path(__file__).resolve().parents[5]
sys.path.insert(0,str(REPO/'reports'/'circle-packing-20261213'))
from check_345 import graphs,orbit
def primitive(f,n):
    edges = {tuple(sorted(e)) for face in f for e in combinations(face,2)}
    neighbors = [set() for _ in range(n+3)]
    for a,b in edges:
        neighbors[a].add(b);neighbors[b].add(a)
    return all(len(neighbors[a]&neighbors[b])==2 for a,b in edges)
if __name__=='__main__':
 for n in range(3,int(sys.argv[1])+1):
    count=0;unique=0
    with open('core%d.jsonl'%n,'w') as fp:
        for f in graphs(n):
            if primitive(f,n):
                fp.write(dumps(f,separators=(',',':'))+'\n')
                count+=1;unique+=int(f==min(orbit(f)))
    print(n,count,unique,flush=True)
