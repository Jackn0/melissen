from pathlib import Path
from functools import lru_cache
from itertools import permutations,product
import json,sys
from table import bit,join,chunks,joinpr
def extract(n,m):
    e=tuple((a,b) for b in range(3,n+3) for a in range(b) if bit(a,b)&m)
    assert len(e)==3*n and m==sum(bit(a,b) for a,b in e)+bit(2,1)
    return e

def adj(n,g):
    d=[set() for _ in range(n+3)]
    for i,j in g:
        d[i].add(j);d[j].add(i)
    return d

def canon(n,g):
    d=adj(n,g)
    vals=[0,1,2]+[3]*n
    for r in range(n):
        keys=[(vals[i],tuple(sorted(vals[j] for j in d[i]))) for i in range(3,n+3)]
        ks=sorted(set(keys))
        v=[0,1,2]+[3+ks.index(j) for j in keys]
        if v==vals:break
        vals=v
    best=None
    for subsets in product(*(permutations([j for j,x in enumerate(v) if x==t]) for t in range(3,max(v)+1))):
        p=(0,1,2)+sum(subsets,())
        q=tuple(p.index(i) for i in range(n+3))
        gp=tuple(sorted(tuple(sorted((q[i],q[j]))) for i,j in g))
        if best is None or gp<best[0]:best=(gp,tuple(i-3 for i in p[3:]))
    return best

def components(d,V):
    avail=set(V)
    while avail:
        r={avail.pop()};q=list(r)
        while q:
            nxt=d[q.pop()] & avail
            avail-=nxt;q.extend(nxt);r.update(nxt)
        yield r

def symbolic(n,g):
    d=adj(n,g); V=set(range(3,n+3));W=set(range(3))
    I=next((i for i in V if W<=d[i]),None)
    if I==None:return None
    labels={I:('root',)};cnt=[0]*3
    for sector in components(d,V-{I}):
        walls=set.union(*(d[i] & W for i in sector))
        assert len(walls)==2
        a,=W-walls
        path=[I]
        while True:
            j=next((i for i in sector if walls<=d[i] and i in d[path[-1]] and i not in path),None)
            if j==None:break
            labels[j]=('stem',a,len(path)-1)
            path.append(j)
        cnt[a]=len(path)-1
        for component in components(d,sector-set(path)):
            inner=set.union(*(d[i] for i in component))-component
            if len(inner & W)>1:return False
            near=sorted(path.index(j) for j in inner if j in path)
            if not near or near[-1]-near[0]>1:return False
            b=next(iter(inner & W),(a+1)%3)==(a+2)%3
            level=min(near[0],max(0,len(path)-2))
            for i in component:labels[i]=('pad',a,level,b)
    return cnt,[labels[i] for i in range(3,3+n)]

@lru_cache(None)
def catalogue(n):
    rows=json.loads(Path('certs',f'table{n}.json').read_text())
    labeled=[canon(n,extract(n,m)) for k,r,m in rows]
    allg=sorted(set(g for g,p in labeled))
    sy={g:symbolic(n,g) for g in allg}
    types=[[g for g in allg if bool(sy[g])],[g for g in allg if sy[g]==False],[g for g in allg if sy[g] is None]]
    print(n,len(labeled),len(allg),list(map(len,types)))
    ordered=sum(types,[]); idx={g:i for i,g in enumerate(ordered)}
    data=[(g,sy[g]) for g in ordered]
    Path('certs',f'catalog{n}.json').write_text(json.dumps(data,separators=(',',':')))
    return data,[(idx[g],p) for g,p in labeled],list(map(len,types))
if __name__=='__main__':
 for n in [5,6]:catalogue(n)

