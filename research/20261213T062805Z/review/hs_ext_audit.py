"""Repeat the two mixed and one top derivative checks with finer dyadic bounds."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import tempfile, subprocess, hashlib,time,sys,os
root=Path(__file__).resolve().parents[1];src=root/'search'
weights=root/'review'/'cusp'/'extended'
def demand(valid):
    if not valid:raise ValueError("invalid certificate")
eps=F(1,2**41)
demand(sum(F(31)**k/factorial(k) for k in range(49))>1/eps)
demand(10*F(314159,100000)>31)
demand(2*F(2,5)**29/(29*(1-F(2,5)**2))<eps)
demand(16*F(22,7)**32/factorial(32)<eps)
demand(2*F(1,2)**13/factorial(13)<eps)
for file in ('hp_bounds.py','hs_bounds.py','hs_ext_bounds.py'):
    subprocess.run([sys.executable,'-B',src/file],check=True,timeout=20)
with tempfile.TemporaryDirectory() as p:
    tmp=Path(p)
    (tmp/'hs_read.hpp').write_bytes((src/'hs_read.hpp').read_bytes())
    (tmp/'dyadic.hpp').write_text((root/'edge'/'dyadic.hpp').read_text().replace('B=36','B=41'))
    s=(src/'hs_ext.cpp').read_text().replace('../edge/','').replace('b< -26*S','b< -31*S')
    s=s.replace('3*(u.b-u.a)>=w.b-w.a','5*(u.b-u.a)>=2*(w.b-w.a)')
    (tmp/'main.cpp').write_text(s)
    exe=tmp/'ac'
    subprocess.run([os.environ.get('CXX','clang++'),'-std=c++17','-Wall','-Wextra','-O3','-ftrapv','-fsanitize=undefined',
                    '-fno-sanitize-recover=all',tmp/'main.cpp','-o',exe],timeout=60,check=True)
    last=2000000000000
    for i,line in enumerate((weights/'manifest.txt').read_text().splitlines()):
        tag,lo,hi,other=line.split()
        demand(tag==f'{i:03}' and last==int(lo)<int(hi))
        last=int(hi)
        head=weights/(tag+'.hdr');data=weights/(tag+'.dat')
        if '--wait' in sys.argv:
            stop=time.monotonic()+240
            while not head.exists() and time.monotonic()<stop:time.sleep(1)
        demand(head.read_text().split()[:2]==[lo,hi])
        r=subprocess.run([exe,data,lo,hi,'89'],check=True,capture_output=True,text=True,timeout=100)
        demand('proved' in r.stdout and not r.stderr)
        print(tag,lo,hi,hashlib.sha256(head.read_bytes()+data.read_bytes()).hexdigest(),r.stdout.strip().splitlines()[-1],flush=True)
    demand(last==2200000000000)
    print('PASS continuity and AC BC CC derivatives')

