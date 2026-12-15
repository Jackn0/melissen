from catalog import *
def start(n,deps):
    return ''.join('import Six.'+x+'\n' for x in deps)+f'''
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C{n}
open Malfatti Coding Coding.Tab{n}
'''
def end(n):return f'\nend MelissenBridge.Graphs.C{n}\n'
def bt(xs):return join(xs,lambda i,l,r:f'(.join {i} {l} {r})')[1]
def bp(xs):return join(xs,lambda i,l,r:f'(Book.pair {i} {l} {r})')[1]
def gp(i):return f'g{i}'
def groups(sizes,w=16):
    i=0
    for a,sz in enumerate(sizes):
        yield a,chunks(list(range(i,i+sz)),w)
        i+=sz
def emit(n,wt=48):
    data,hints,sizes=catalogue(n)
    d=Path('Six',f'Tab{n}')
    src=start(n,['Catalog',f'Tab{n}.Data0'])
    for i,(g,_) in enumerate(data):
        src+=f'def {gp(i)} : Graph := ['+','.join(f'({a},{b})' for a,b in g)+']\n'
    top=[]
    for a,blocks in groups(sizes):
        mids=[]
        for block in blocks:
            j=block[0]
            xs=[(i,'(.single '+gp(i)+')') for i in block]
            src+=f'def part{j} : Book := '+bt(xs)+'\n'
            mids.append((j,f'part{j}'))
        src+=f'def section{a} : Book := '+bt(mids)+'\n'
        top.append((mids[0][0],f'section{a}'))
    src+=f'def book : Book := '+bt(top)+'\n'
    src+=f'theorem assembled {{p : Graph → Prop}} (h0 : section0.done p) (h1 : section1.done p) (h2 : section2.done p) : book.done p :=\n  '+bp([(i,f'h{j}') for j,(i,_) in enumerate(top)])+'\n'
    (d/'Book.lean').write_text(src+end(n))
    hs=chunks(hints,wt)
    proof=[]
    masks=json.loads(Path('certs',f'table{n}.json').read_text())
    allblocks=chunks(list(range(len(hs))),32)
    for z,ids in enumerate(allblocks):
        src=start(n,[f'Tab{n}.Book'])
        for ix in ids:
            hintsHere=hs[ix]
            hintsTree=join([(0,f'(.hint {i} [{",".join(map(str,p))}])') for i,p in hintsHere],lambda _,l,r:f'(.node {l} {r})')[1]
            src+=f'def plan{ix} : Guide := '+hintsTree+'\n'
            src+=f'theorem proof{ix} : follows {n} book plan{ix} b0_{ix} = true := by decide +kernel\n'
            proof.append((masks[ix*wt][2],f'(reduce_guide (by decide) sol proof{ix})'))
        (d/f'Check{z}.lean').write_text(src+end(n))
    src=start(n,[f'Tab{n}.Complete']+[f'Tab{n}.Check{i}' for i in range(len(allblocks))])
    src+=f"""theorem exhaustive {{T : Triangle}} {{B : ℝ}} (sol : book.done (Solved {n} T B))
    (P : Packing T {n}) (O : P.RigidOptimal) : P.area ≤ B := by
  have covered : tab0.every (Safe {n} (Target {n} T B)) :=
    {joinpr(proof)}
  exact classify (by decide) O fun _ r => complete covered r
"""
    (d/'Exhaustive.lean').write_text(src+end(n))
if __name__=='__main__':
 for n in [5,6]:emit(n)

