"""Replay the two checks using a second partition and finer cutoffs."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
top=Path(__file__).resolve().parents[1]
base=top/'review/lattice'
with TemporaryDirectory() as d:
    p=Path(d)
    (p/'proof.cpp').write_text((base/'proof.cpp').read_text().replace('../../edge/dyadic.hpp',str(top/'edge/dyadic.hpp')))
    for name in ['short','row']:
        t=(base/(name+'.cpp')).read_text()
        t=t.replace('(x.a+x.b)/2','(9*x.a+7*x.b)/16').replace('(a.a+a.b)/2','(9*a.a+7*a.b)/16')
        t=t.replace('S/10000','S/20000').replace('j<2048','j<2113').replace(',8192)',',8452)')
        (p/'extra.cpp').write_text(t)
        subprocess.run(['clang++','-std=c++17','-O3','-Wall','-Wextra','-ftrapv','-fsanitize=undefined','-fno-sanitize-recover=all','extra.cpp','-o','replay'],cwd=p,check=True)
        subprocess.run(['./replay'],cwd=p,check=True)
