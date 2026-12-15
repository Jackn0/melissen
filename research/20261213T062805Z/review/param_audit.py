"""Independent verifier replay with a finer mesh, dyadic grid and changed grouping depth."""
import subprocess,tempfile
from pathlib import Path
from fractions import Fraction as Q
from math import factorial
root=Path(__file__).resolve().parents[1]
src=root/'chamber'
weights=root/'review'/'cusp'/'weights'
def check(x):
 if not x:raise ValueError
def exp_gt(x,y):
 check(sum(Q(x)**k/factorial(k) for k in range(62))>y)
exp_gt(30,2**43)
exp_gt(32,1090*2**43//128)
check(2*Q(34,100)**33/(33*(1-Q(34,100)**2))<Q(1,2**43))
check(2*Q(1,2)**15/factorial(15)<Q(1,2**43))
check(Q(22,7)**32/factorial(32)<Q(1,2**43))
check(Q(12,1000)**2*Q(4,3)**11<Q(6,100)**2)
w=Q(157,10)
check((3+Q(144,100)*w*w+Q(25,10)*w+(Q(144,10)+Q(549,100)*w)*w*w/2+Q(196,100)*w**4/12)<Q(42,100)*w**4)
check(Q(42,100)*(1+1/w)/(1-Q(32,6500000))<Q(46,100))
print('scalar bounds passed',flush=True)
with tempfile.TemporaryDirectory() as td:
 p=Path(td)
 for name in ('param.cpp','param.hpp','farparam.hpp','ab.hpp'):
    s=(src/name).read_text().replace('B=42','B=43').replace('dep<17','dep<16').replace('constexpr int n=6;','constexpr int n=7;')
    (p/name).write_text(s)
 cmd=['clang++','-std=c++17','-DGRAN=1280','-O3','-Wall','-Wextra','-ftrapv','-fsanitize=undefined','-fno-sanitize-recover=all',str(p/'param.cpp'),'-o',str(p/'exe')]
 subprocess.run(cmd,check=True,timeout=45)
 for key in ('000','014','080','123','175','207','257'):
    print('rechecking',key,flush=True)
    subprocess.run([str(p/'exe'),str(weights/(key+'.hdr')),str(weights/(key+'.dat'))],check=True,timeout=90)
