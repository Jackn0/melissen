"""Replay every dyadic branch and all accepted inequalities with unbounded ints.
Usage: python3 -B replay.py [3 4 5 6]. No compilation or native helper needed.
"""
from pathlib import Path
import gzip,sys
from collections import Counter
from functools import lru_cache
from graphs import trunks
from expand import classify,exterior
from verify import T,Problem

def require(test,reason):
    if not test:raise ArithmeticError(reason)

def replay(n):
    import verify
    verify.Q=1<<(40 if n<8 else 76)
    counts=Counter()
    filename=Path(__file__).with_name(f'{n}.trace.gz')
    with gzip.open(filename,'rt') as fp:
        for m in range(3,n+1):
            for f in trunks(m):
                p=Problem(f,m)
                counts['trunks']+=1
                ok=lru_cache(maxsize=30000)(p.valid)
                def node(b,B,c,C,depth):
                    require(depth<=46 and b<B and c<C,'invalid split')
                    if exterior(b,B,c,C):
                        counts['outside']+=1
                        return
                    line=fp.readline().strip()
                    if line=='S':
                        counts['split']+=1
                        if B-b>=C-c:
                            mid=(b+B)//2
                            node(b,mid,c,C,depth+1)
                            node(mid,B,c,C,depth+1)
                        else:
                            mid=(c+C)//2
                            node(b,B,c,mid,depth+1)
                            node(b,B,mid,C,depth+1)
                        return
                    X=Y=None
                    if line!='P':
                        xs=tuple(map(int,line.split()))
                        require(len(xs)==2*m,'incorrect number of radii')
                        X,Y=xs[:m],xs[m:]
                        require(ok(X,b,c,False) and ok(Y,B,C,True),'angle test')
                    result=classify(p,n,b,B,c,C,X,Y)
                    require(bool(result),'inconclusive box')
                    counts[result]+=1
                node(T*2//5,T,0,T,0)
                ok.cache_clear()
        require(not fp.read(),'trailing certificate entries')
    require(sum(counts.values())==2*(counts['trunks']+counts['split']),'binary tree count')
    print('OK',n,dict(counts),flush=True)

if __name__=='__main__':
    for n in map(int,sys.argv[1:] or ['3','4','5','6']):replay(n)
