from book import *
import gzip
BIAS=1<<30
def number(p):
    r,x,y=p
    assert min(r,x+BIAS,y+BIAS)>=0
    return f'⟨{r},{x+BIAS},{y+BIAS}⟩'
def cert(t):
    if t is None:return '.empty'
    if len(t)==3:return ('(.wide ' if t[0]==0 else '(.high ')+cert(t[1])+' '+cert(t[2])+')'
    m,data=t
    a='⟨'+','.join(map(str,m))+'⟩'
    tiles=['⟨'+','.join(map(number,rec))+'⟩' for rec in zip(*data)]
    return '(.leaf '+a+' ['+','.join(tiles)+'])'
def proof(n,i):
    with gzip.open(Path('certs',f'n{n}',f'{i}.json.gz'),'rt') as f:t=json.load(f)
    return (f'private def c{i} : Cert :=\n  '+cert(t)+f'\nprivate theorem checked{i} : check {n} g{i} domain c{i} = true := by decide +kernel\n')
def preamble(n):return start(n,[f'Tab{n}.Book','ProofTree'])+'open MelissenBridge.Cells MelissenBridge.Model\n'
def example(n,i):
    s=preamble(n)+proof(n,i)+f"""
theorem test{i} {{T : Triangle}} (o : Sorted T) :
    (Book.single g{i}).done (Solved {n} T (goal T {n})) :=
  entry (by decide) o checked{i}
"""+end(n)
    Path('tests',f'Example{n}.lean').write_text(s)
if __name__=='__main__':
    example(5,319);example(6,1540)

