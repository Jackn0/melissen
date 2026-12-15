"""Independent spot checks of arithmetic, selection, interpolation and tables."""
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory
from fractions import Fraction as Q
from math import factorial,ceil,floor
from collections import Counter
import sys
BASE=Path(__file__).resolve().parent.parent
SRC=BASE/'review'/'cusp'
S=10**12
sys.path.insert(0,str(SRC))
import weights
def run(args,**kw):
    return subprocess.run([str(a) for a in args],timeout=100,check=True,**kw)
def exe(path,name,cpp,*opt):
    e=path/name
    run(['clang++','-std=c++17','-O2','-fno-sanitize-recover=all','-fsanitize=undefined','-g','-Wall','-Wextra',*opt,cpp,'-o',e])
    return e
def verify(plan):
    assert plan[0][0]==1305686728000 and plan[-1][1]==2*S
    p=plan[0][0]
    for a,b,c in plan:
        assert a==p and a<b
        if c:assert 1312*10**9<=c<=2*S and (c<a or b<c)
        p=b
    assert Q(1,2)**65/65<Q(1,2**46)
    y=Q(34,100)+Q(1,2**46)
    assert 2*y**37/(37*(1-y**2))<Q(1,2**46)
    assert Q(2,2**16*factorial(17))<Q(1,2**46)
    assert 2*Q(1,3)**33/(33*(1-Q(1,9)))<Q(1,2**42)
    assert Q(2,factorial(17))<Q(1,2**42)
    assert Q(22,7)**32/factorial(32)<Q(1,2**42)
    print('mesh',len(plan),'arithmetic remainders OK')
def evaluate(path,lam,convert,a,b):
    r=path/'raw';o=path/'bins'
    with r.open('wb') as h:run([lam,a,b],stdout=h)
    run([convert,r,SRC/'disks.dat',o,512,1024])
    tag=r.open().readline()
    lines=[list(map(int,x.split())) for x in o.read_text().splitlines()]
    assert all(len(v)==12 and 0<=v[0]<=v[1]<=S and all(0<=v[k]<=v[k+1] for k in range(2,12,2)) for v in lines)
    if a!=b:return tag,lines
    x,y,lo,hi=map(int,tag.split())
    assert x==a==b==y and 0<lo<=hi
    m=Q(sum(v[2]+v[3] for v in lines),lo+hi)
    return m,[v[:2]+[Q(v[k],hi if not k%2 else lo) for k in range(2,12)] for v in lines]
def check_table(n,plan,runat):
    a,b,c=plan[n]
    fn=SRC/'weights'/('%03d'%n)
    header=fn.with_suffix('.hdr').read_text()
    lines=[list(map(int,x.split())) for x in fn.with_suffix('.dat').read_text().splitlines()]
    if c is None:
        assert (header,lines)==runat(a,b)
    else:
        paired=[runat(k,k) for k in (a,b,c)]
        p,q,_=[x[0] for x in paired]
        assert list(map(int,header.split()))==[a,b,floor(10*S/max(p,q)),ceil(10*S/min(p,q))]
        assert all(len(x[1])==len(lines) for x in paired)
        for item,(v,w,u) in zip(lines,zip(*(x[1] for x in paired))):
            assert item[:2]==v[:2]==w[:2]==u[:2]
            for k in range(2,12,2):
                val=[v[k]/p,w[k]/q]
                if c>b: val.append(((c-a)*w[k]-(b-a)*u[k+1])/((c-b)*p))
                else: val.append(((b-c)*v[k]-(b-a)*u[k+1])/((a-c)*q))
                top=max(v[k+1]/p,w[k+1]/q)
                assert item[k]==max(0,floor(10*S*min(val)))
                assert item[k+1]==ceil(10*S*top)
    print('OK',n,a,b,c)
def main():
    plan=weights.grid();verify(plan)
    with TemporaryDirectory(dir=Path(__file__).parent) as d:
        path=Path(d)
        disks=exe(path,'disks',SRC/'disks.cpp')
        assert run([disks],stdout=subprocess.PIPE).stdout==(SRC/'disks.dat').read_bytes()
        convert=exe(path,'hs_convert',BASE/'search'/'hs_convert.cpp')
        la=exe(path,'first',SRC/'lambda.cpp','-DTERMS=2400')
        lb=exe(path,'later',SRC/'lambda.cpp','-DTERMS=1240')
        go=lambda a,b:evaluate(path,la if a<1420*10**9 else lb,convert,a,b)
        for n in map(int,sys.argv[1:]):check_table(n,plan,go)
if __name__=='__main__':main()
