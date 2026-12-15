"""Explicit angle assignments for rooted primitive strip triangulations."""
from pathlib import Path
import gzip,json,sys
from ten import require,expect,canonical_graph
ROOT=Path(__file__).resolve().parents[1]


def assignment(m,faces):
    f=faces[1:]
    require(faces[0]==(0,1,3) and len(f)==2*m,"distinguished face")
    deg=[0]*(m+3)
    sets=[]
    forced={}
    for i,t in enumerate(f):
        for v in t:deg[v]+=1
        b=set(t)&{0,1}
        e=set(t)&{2,3}
        require(len(b)<=1 and len(e)<=1,"quad diagonals")
        if b or e:forced[i]=min(b or e)
        else:sets.append(i)
    units=[max(0,x-4) if v>=4 else 0 for v,x in enumerate(deg)]
    require(sum(units)==len(sets) and min(deg[4:])>=4,"total")
    # Augmenting paths with a capacity list instead of copied vertices.
    match=[[] for v in deg]
    def try_face(i,seen):
        for v in f[i]:
            if v in seen:continue
            seen.add(v)
            if len(match[v])<units[v]:
                match[v].append(i)
                return True
            for s,j in enumerate(match[v]):
                if try_face(j,seen):
                    match[v][s]=i
                    return True
        return False
    for i in sets:require(try_face(i,set()),"Hall")
    zero=dict(forced)
    for v,ls in enumerate(match):
        for i in ls:
            require(i not in zero,"double assignment")
            zero[i]=v
    actual=[0]*(m+3)
    for i,t in enumerate(f):
        require(zero[i] in t,"wrong incidence")
        for v in t:actual[v]+=int(zero[i]!=v)
    require(actual==[0,0,2,2]+[4]*(m-1),"angle sums")
    return len(sets)


def run(n):
    _,counts=expect(n)
    for m in range(3,n+1):
        total=0
        unique=set()
        with gzip.open(ROOT/'four'/f'core{m}.jsonl.gz','rt') as stream:
            for row in stream:
                f=tuple(map(tuple,json.loads(row)))
                k=canonical_graph(f,m)
                require(k not in unique,'duplicate')
                unique.add(k)
                total+=assignment(m,f)
        require(len(unique)==counts[m],"incomplete")
        print("PASS",m,"graphs",len(unique),"interior faces assigned",total,flush=True)


if __name__=='__main__':
    import signal
    signal.alarm(120)
    run(int(sys.argv[1]) if len(sys.argv)>1 else 10)
