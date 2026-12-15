"""Untrusted generator for exact trace closure tables. Only Lean is trusted."""
import sys, os, json, pathlib, math
from pathlib import Path
def bit(a,b):return 1 << (16*max(a,b) + min(a,b))
def initial(k):
    row=tuple(range(3,3+k))
    m=sum(bit(a,b) for a,b in zip((2,)+row,row+(1,))) + sum(bit(a,0) for a in row)
    return (k,row,m)
def follow(n,x):
    k,row,m=x; full=(2,)+row+(1,)
    if k<n:
        for j in range(len(row)+1):
            yield (k+1,row[:j]+(k+3,)+row[j:],m|bit(full[j],k+3)|bit(k+3,full[j+1]))
    for j in range(len(row)):
        e=bit(full[j],full[j+2])
        if m&e==0:
            yield (k,row[:j]+row[j+1:],m|e)
def levels(n):
    banks=[set() for _ in range(2*n+1)]
    for k in range(n+1):banks[2*n-k].add(initial(k))
    for d in reversed(range(1,2*n+1)):
        for st in banks[d]:banks[d-1].update(follow(n,st))
    for d,b in enumerate(banks):
        assert len({m for k,r,m in b})==len(b)
        assert all(2*(n-k)+len(r)==d for k,r,m in b)
    return [sorted(b,key=lambda q:q[2]) for b in banks]
def join(xs,fn):
    if len(xs)==1:return xs[0]
    i=len(xs)//2
    v=xs[i][0]
    return xs[0][0],fn(v,join(xs[:i],fn)[1],join(xs[i:],fn)[1])
def tree(xs):
    return join(xs,lambda m,a,b:f'(.join {m} {a} {b})')[1]
def joinpr(xs):
    return join(xs,lambda m,a,b:f'(Tree.combine {m} {a} {b})')[1]
def chunks(l,w):
    return [l[i:i+w] for i in range(0,len(l),w)]
def state(z):
    k,r,m=z
    return m,f'(.leaf ⟨{k},[{",".join(map(str,r))}],{m}⟩)'
def emit(n,w):
    banks=levels(n)
    sub=f'Tab{n}'
    folder=Path('Six')/sub
    folder.mkdir(exist_ok=True)
    Path('.out/Six',sub).mkdir(parents=True,exist_ok=True)
    Path('logs',sub).mkdir(parents=True,exist_ok=True)
    Path('certs',f'table{n}.json').write_text(json.dumps(banks[0],separators=(',',':')))
    def pre(deps):
        return ''.join('import Six.'+x+'\n' for x in deps)+f'''
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.{sub}
'''
    end=f'\nend MelissenBridge.Coding.{sub}\n'
    for d,b in enumerate(banks):
        blocks=chunks(b,w)
        print(n,d,len(b),len(blocks))
        data=pre(['Frontier']);keys=[];proof=[]
        if d>0:
            st=pre([sub+f'.Data{d-1}',sub+f'.Data{d}'])
            st+=f'variable {{p : ℕ → Prop}}\n'
        for i,g in enumerate(blocks):
            a=f'b{d}_{i}'
            data+=f'def {a} : Tree := '+tree([state(x) for x in g])+'\n'
            keys.append((g[0][2],a))
            if d>0:
                st+=f'private theorem v{a} : Tree.all (Tree.check {n} tab{d-1}) {a} = true := by decide +kernel\n'
                proof.append((g[0][2],f'(Tree.layer h v{a})'))
        data+=f'def tab{d} : Tree := '+tree(keys)+'\n'
        (folder/f'Data{d}.lean').write_text(data+end)
        if d>0:
            st+=f'theorem step{d} (h : Tree.every (Safe {n} p) tab{d-1}) : Tree.every (Safe {n} p) tab{d} :=\n  '+joinpr(proof)+'\n'
            if d>=n:
                st+=f'theorem root{d} (h : Tree.every (Safe {n} p) tab{d}) : Safe {n} p (start {2*n-d}) :=\n  Tree.found h (by decide +kernel)\n'
            (folder/f'Step{d}.lean').write_text(st+end)
    allp=pre([sub+f'.Step{d}' for d in range(1,2*n+1)])
    allp+=f'theorem complete {{p : ℕ → Prop}} (h0 : Tree.every (Safe {n} p) tab0) {{m}}\n    (r : Reachable {n} ⟨{n},[],m⟩) : p m := by\n'
    for d in range(1,2*n+1):allp+=f'  have h{d} := step{d} h{d-1}\n'
    allp+='  apply Safe.finish (Safe.follow _ r)\n  intro k bound\n  have options : '+' ∨ '.join(f'k = {i}' for i in range(n+1))+' := by omega\n  rcases options with '+' | '.join(['rfl']*(n+1))+'\n'
    for d in reversed(range(n,2*n+1)):allp+=f'  · exact root{d} h{d}\n'
    (folder/'Complete.lean').write_text(allp+end)
if __name__=='__main__':emit(int(sys.argv[1]),int(sys.argv[2]) if len(sys.argv)>2 else 48)

