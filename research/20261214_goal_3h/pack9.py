"""Bundle the project's exact greedy CLI with the new sufficient condition."""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import sys
D=Path(__file__).resolve().parent
old=D.parent/'20261213T062805Z'
def bundle(out):
    with ZipFile(out,'w') as z:
        def add(path,body):
            z.writestr(ZipInfo(path),body,compress_type=ZIP_DEFLATED)
        add('__main__.py',"""import sys
if sys.argv[1:2]==['verify']:
    sys.argv.pop(1)
    from algorithm.verify import main
else:
    from greedy import main
main()
""")
        for fn in ['greedy.py']+['algorithm/'+s+'.py' for s in ['__init__','algebra','bounds','symbolic','verify']]:
            src=(old/fn).read_text(encoding='utf8')
            if fn=='algorithm/algebra.py':
                for a,b in [('return self.at_most(key, 8)','return self.at_most(key, 9)'),
                            ('g_k/R >= 1/8','g_k/R >= 1/9'),
                            ('apex/EIGHTH.md','R36_NINTH.md'),('B = R/g <= 8','B = R/g <= 9'),
                            ('Ideal greedy disks only.', 'Ideal greedy disks, conditional on the local computer-assisted proofs (not externally reviewed).')]:
                    assert src.count(a)==1
                    src=src.replace(a,b)
                for stem in ['atlas','apex','search','endcap','chain','theory']:
                    src=src.replace('"'+stem+'/', '"../20261213T062805Z/'+stem+'/')
            if fn=='greedy.py':
                src=src.replace('print(f"Ideal greedy prefixes','print("Scope relies on local research proofs, pending review.")\n            print(f"Ideal greedy prefixes')
            add(fn,src)
if __name__=='__main__':bundle(D/'melissen9.pyz')

