"""Independent perturbed interval replay for chamber/ab.cpp, writes under review only."""
from pathlib import Path
import hashlib, subprocess, sys, tempfile, os
p=Path(__file__).resolve().parent
src=p.parent/'chamber'
data=Path(sys.argv[1]).resolve()
code=(src/'ab.cpp').read_text()
head=(src/'ab.hpp').read_text()
def sha(f): return hashlib.sha256(f.read_bytes()).hexdigest()
for f in [src/'ab.cpp',src/'ab.hpp',src/'convert.hpp',data]: print(f.name,sha(f),flush=True)
assert 'B=42' in head and 'J=-4-2*o*rx' in code
head=head.replace('B=42','B=43')
code=code.replace('j*d2*a.tk','j*(d2*a.tk)')
for v in ['p','L','V']:
    code=code.replace(f'({v}.a+{v}.b)/2',f'{v}.a+({v}.b-{v}.a)*33/64')
code=code.replace('dep>=30','dep>=33')
code=code.replace('GRAN 1024','GRAN 2048')
code=code.replace('rat(11,10)','rat(107,100)')
print('43 fractional bits, split at 33/64, Fourier tail 1.07, 2048 table, 768 input bins, UBSan',flush=True)
with tempfile.TemporaryDirectory(dir=p) as td:
    t=Path(td)
    (t/'ab.hpp').write_text(head)
    (t/'ab.cpp').write_text(code)
    convert=(src/'convert.hpp').read_text().replace('bins=512','bins=768')
    assert 'bins=768' in convert
    (t/'convert.hpp').write_text(convert)
    env=dict(os.environ,TMPDIR=str(t))
    subprocess.run(['clang++','-std=c++20','-Wall','-Wextra','-O3','-fsanitize=undefined,implicit-integer-truncation','-fno-sanitize-recover=all','ab.cpp','-o','ab'],cwd=t,check=True,timeout=90,env=env)
    subprocess.run(['./ab',str(data)],cwd=t,check=True,timeout=180,env=env)
