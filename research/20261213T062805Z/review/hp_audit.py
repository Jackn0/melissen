"""Recheck search/HYPER_SIGN using finer dyadics, a different split, and UBSan."""
from fractions import Fraction as Q
from math import factorial
from pathlib import Path
import tempfile, subprocess, hashlib
root=Path(__file__).resolve().parents[1]
src=root/'search';table=root/'review'/'cusp'/'mass.dat'
def check(b):
    if not b:raise ValueError("invalid enclosure")
B=41
eps=Q(1,2**B)
def expgt(x,y):
    check(sum(Q(x)**k/factorial(k) for k in range(49))>y)
expgt(31,2**B)
check(10*Q(314159,100000)>31)
check(2*Q(2,5)**29/(29*(1-Q(2,5)**2))<eps)
check(16*Q(22,7)**32/factorial(32)<eps)
check(2*Q(1,2)**13/factorial(13)<eps)
print('table',hashlib.sha256(table.read_bytes()).hexdigest(),flush=True)
subprocess.run(['python3','-B',str(src/'hp_bounds.py')],check=True,timeout=20)
with tempfile.TemporaryDirectory() as p:
    tmp=Path(p)
    (tmp/'hp_convert.hpp').write_bytes((src/'hp_convert.hpp').read_bytes())
    (tmp/'dyadic.hpp').write_text((root/'edge'/'dyadic.hpp').read_text().replace('B=36','B=41'))
    s=(src/'hp_verify.cpp').read_text().replace('../edge/','').replace('b< -26*S','b< -31*S')
    s=s.replace('3*width(u),k=width(w),l=width(y)','5*width(u),k=2*width(w),l=2*width(y)')
    (tmp/'main.cpp').write_text(s)
    binary=tmp/'hp'
    subprocess.run(['clang++','-std=c++17','-Wall','-Wextra','-O3','-ftrapv','-fsanitize=undefined',
                    '-fno-sanitize-recover=all',str(tmp/'main.cpp'),'-o',str(binary)],timeout=30,check=True)
    subprocess.run([str(binary),str(table),'113'],check=True,timeout=120)
