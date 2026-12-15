"""Recompute the 60 final L160 cases with UBSan, independently by bins."""
import sys, subprocess, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
D=Path(__file__).resolve().parent
if not __debug__:raise SystemExit('Do not use -O')
with tempfile.TemporaryDirectory() as td:
    exe=Path(td)/'l160'
    subprocess.run(['c++','-std=c++17','-O3','-fsanitize=undefined','-fno-sanitize-recover=undefined',D/'l160.cpp','-o',exe],check=True)
    reference=(D/'l160_checked.log').read_text().splitlines()
    def item(job):
        i,j=job
        p=subprocess.run([exe,str(i),str(j)],capture_output=True,check=True,text=True)
        assert not p.stderr and p.stdout.split()[:-1]==reference[6*i+j].split()[:-1]
        return p.stdout
    jobs=[(i,j) for i in [4,6,7,5,3,2,1,0,8,9] for j in [5,0,1,2,3,4]]
    jobs.sort(key=lambda ij:-int(reference[6*ij[0]+ij[1]].split()[3]))
    with ThreadPoolExecutor(int(sys.argv[1]) if sys.argv[1:] else 6) as pool:
        table=dict(zip(jobs,pool.map(item,jobs)))
    for ij in sorted(table):print(table[ij],end='')

