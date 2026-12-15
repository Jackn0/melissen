"""Build the three finite checks from source, recompute and compare the common table."""
import hashlib
from pathlib import Path
import subprocess as sp
import sys, tempfile, os
base=Path(__file__).resolve().parents[1]
def run(*argv,**options):
    sp.run(list(map(str,argv)),cwd=base,check=True,**options)
with tempfile.TemporaryDirectory(prefix='circle_chamber_') as out:
    p=Path(out)
    for f in ('review/cusp/mass','search/hp_verify','chamber/ab'):
        run(os.environ.get('CXX','clang++'),'-std=c++17','-O3','-Wall','-Wextra','-ftrapv',
            '-fsanitize=undefined','-fno-sanitize-recover=all',f+'.cpp','-o',p/Path(f).name)
    run(sys.executable,'-B','search/hp_bounds.py')
    with (p/'mass.dat').open('wb') as target:
        run(p/'mass',stdout=target)
    data=(p/'mass.dat').read_bytes()
    print('mass.dat SHA256',hashlib.sha256(data).hexdigest(),flush=True)
    if data!=(base/'review/cusp/mass.dat').read_bytes():
        raise ValueError('table mismatch')
    run(p/'hp_verify',p/'mass.dat')
    run(p/'ab',p/'mass.dat')
    print('PASS chamber finite checks')
