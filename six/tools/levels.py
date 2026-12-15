from printing import *
def export(n):
    data=json.loads(Path('certs',f'catalog{n}.json').read_text())
    sizes=[sum(1 for g,s in data if s),sum(1 for g,s in data if s==False),sum(1 for g,s in data if s is None)]
    d=Path('Six',f'Tab{n}')
    names=[];section=[]
    for phase,blocks in groups(sizes):
        if phase==0:continue
        mid=[]
        for block in blocks:
            j=block[0]
            head=preamble(n)
            branch=[]
            for i in block:
                head+=proof(n,i)
                branch.append((i,f'(entry (by decide) o checked{i})'))
            head+=f'theorem boxes{j} {{T : Triangle}} (o : Sorted T) : part{j}.done (Solved {n} T (goal T {n})) :=\n  '+bp(branch)+'\n'
            mid.append((j,f'(boxes{j} o)'))
            names.append(f'Tab{n}.Cell{j}')
            (d/f'Cell{j}.lean').write_text(head+end(n))
        section.append(f'theorem section{phase}_valid {{T : Triangle}} (o : Sorted T) : section{phase}.done (Solved {n} T (goal T {n})) :=\n  '+bp(mid)+'\n')
    tail=start(n,[f'Tab{n}.Symbols',f'Tab{n}.Exhaustive']+names)+'open MelissenBridge.Cells MelissenBridge.Model\n'
    tail+='\n'.join(section)+f"""
theorem solutions {{T : Triangle}} (o : Sorted T) : book.done (Solved {n} T (goal T {n})) :=
  assembled (symbols T) (section1_valid o) (section2_valid o)

theorem sorted_upper {{T : Triangle}} (o : Sorted T) (P : Packing T {n}) (opt : P.RigidOptimal) :
    P.area ≤ goal T {n} := exhaustive (solutions o) P opt
"""
    (d/'Sorted.lean').write_text(tail+end(n))
    Path('certs',f'cell{n}.list').write_text(''.join(x.replace('.','/')+'\n' for x in names))
    print(n,sizes,len(names))
if __name__=='__main__':
    export(5);export(6)

