"""Independent replay with alternate precision and subdivision, bounded wall time."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import sys
import hashlib
here=Path(__file__).resolve().parent
base=here.parent
func=base/'shear'
table=func/'fit_5385_32_20.dat'
def run(*argv):
    print('run',*(str(x) for x in argv),flush=True)
    subprocess.run(argv,check=True,timeout=120)
for file in [func/'prove.cpp',base/'edge/dyadic.hpp',func/'univariate.py',table]:
    print(hashlib.sha256(file.read_bytes()).hexdigest(),file.name)
run(sys.executable,'-B',func/'univariate.py',table)
src=(func/'prove.cpp').read_text()
header=(base/'edge/dyadic.hpp').read_text()
with TemporaryDirectory(dir=here) as td:
    home=Path(td)
    for bits in [36,40]:
        cur=src.replace('../edge/dyadic.hpp','arithmetic.hpp')
        if bits==40:
            cur=cur.replace('.002+double','.005+double')
            cur=cur.replace('Z m=(t.a+t.b)/2;', 'Z m=(t.a+t.b)/2 + (t.b-t.a)/32;')
        (home/'probe.cpp').write_text(cur)
        (home/'arithmetic.hpp').write_text(header.replace('int B=36;',f'int B={bits};'))
        print('bits',bits,flush=True)
        run('clang++','-O3','-std=c++17','-Wall','-Wextra','-ftrapv','-fsanitize=undefined,implicit-integer-truncation','-fno-sanitize-recover=all',home/'probe.cpp','-o',home/'verify')
        run(home/'verify','32',table)
