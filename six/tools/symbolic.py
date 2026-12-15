from book import *
def tag(l):
    if l[0]=='root':return '.root'
    if l[0]=='stem':return f'.stem {l[1]} {l[2]}'
    assert l[0]=='pad'
    return f'.aux {l[1]} {l[2]} {str(l[3]).lower()}'

def emit(n):
    raw=json.loads(Path('certs',f'catalog{n}.json').read_text())
    size=sum(1 for e,s in raw if s)
    data=next(groups([size]))[1]
    d=Path('Six',f'Tab{n}')
    bs=chunks(data,18)
    allproof=[]
    for z,blocks in enumerate(bs):
        src=start(n,[f'Tab{n}.Book','Symbolic'])+f"""
open MelissenBridge.Model
private theorem one{z} (T : Triangle) {{g : Graph}} {{p : Plan}} (h : planOK {n} g p = true) :
    (Book.single g).done (Solved {n} T (goal T {n})) := planned T (by decide) h
"""
        for bl in blocks:
            pr=[]
            for j in bl:
                g,(cnt,lab)=raw[j]
                src+=f'def planS{j} : Plan := ⟨{cnt[0]},{cnt[1]},{cnt[2]},['+','.join(map(tag,lab))+']⟩\n'
                src+=f'private theorem ok{j} : planOK {n} g{j} planS{j} = true := by decide +kernel\n'
                pr.append((j,f'(one{z} T ok{j})'))
            src+=f'theorem sym{bl[0]} (T : Triangle) : part{bl[0]}.done (Solved {n} T (goal T {n})) :=\n  '+bp(pr)+'\n'
            allproof.append((bl[0],f'(sym{bl[0]} T)'))
        (d/f'Plans{z}.lean').write_text(src+end(n))
    src=start(n,[f'Tab{n}.Plans{z}' for z in range(len(bs))])+'open MelissenBridge.Model\n'
    src+=f'theorem symbols (T : Triangle) : section0.done (Solved {n} T (goal T {n})) :=\n  '+bp(allproof)+'\n'
    (d/'Symbols.lean').write_text(src+end(n))
if __name__=='__main__':
 for n in [5,6]:emit(n)

