"""Independent generation and exact-rational comparison of every tabulated exponent box."""
from fractions import Fraction as F
from pathlib import Path
from math import ceil,floor
import subprocess, time, tempfile, hashlib
src=Path('../review/cusp')
weights=src/'extended'
import sys
sys.path.insert(0,str(src.resolve()))
from extend import programs,constants
P=10**12

def enforce(cond,tag):
    if not cond:raise ValueError(tag)

def make(suffix,source,*flags):
    p=work/suffix
    cmd=['clang++','-std=c++17','-O3','-Wall','-Wextra','-ftrapv',*flags,str(source),'-o',str(p)]
    subprocess.run(cmd,timeout=60,check=True)
    return str(p)

def capture(*cmd):
    return subprocess.run(cmd,capture_output=True,check=True,timeout=60).stdout

def rawbins(a,b):
    exe=front if a<1420000000000 else back
    raw=capture(exe,str(a),str(b))
    infile=work/'tmp.tail'
    outfile=work/'tmp.csv'
    infile.write_bytes(raw)
    capture(conv,str(infile),str(src/'disks.dat'),str(outfile),'512','1024')
    return raw.split(b'\n')[0]+b'\n',outfile.read_bytes()

def read(hdr,tab):
    a,b,l,r=map(int,hdr.split())
    enforce(a==b and r>=l>0, 'normalization interval')
    rows=[list(map(int,k.split())) for k in tab.splitlines()]
    enforce(len(rows)==512,'nonempty slices')
    normalization=F(sum(t[2]+t[3] for t in rows),l+r)
    return normalization,rows,l,r

def endpoint(k):
    if k not in cache:cache[k]=read(*rawbins(k,k))
    return cache[k]

def rebuild(a,b,c):
    if not c:return rawbins(a,b)
    enforce(c<a or c>b,'extrapolation')
    p,A,l1,r1=endpoint(a)
    q,B,l2,r2=endpoint(b)
    _,C,l3,r3=endpoint(c)
    header=f'{a} {b} {floor(10*P/max(p,q))} {ceil(10*P/min(p,q))}\n'
    lines=[]
    for x,y,z in zip(A,B,C):
        enforce(len(x)==len(y)==len(z)==12 and x[:2]==y[:2]==z[:2],'bin definition')
        row=x[:2]
        for k in range(2,12,2):
            lv=F(x[k],r1);rv=F(y[k],r2)
            if c>b:
                slope=(F(z[k+1],l3)-rv)/(c-b)
                left=rv-(b-a)*slope
                right=rv
            else:
                slope=(lv-F(z[k+1],l3))/(a-c)
                left=lv
                right=lv+(b-a)*slope
            lower=max(0,floor(10*P*min(left/p,right/q,lv/p,rv/q)))
            upper=ceil(10*P*max(F(x[k+1],l1)/p,F(y[k+1],l2)/q))
            row.extend([lower,upper])
        lines.append(' '.join(map(str,row))+'\n')
    return header.encode(),''.join(lines).encode()

with tempfile.TemporaryDirectory(dir='.') as tmp:
    work=Path(tmp).absolute()
    cache={}
    constants()
    front,conv,ab=map(str,programs(work,('-fsanitize=undefined','-fno-sanitize-recover=all')))
    back=front
    disks=make('interior',src/'disks.cpp','-fsanitize=undefined','-fno-sanitize-recover=all')
    enforce(capture(disks)==(src/'disks.dat').read_bytes(),'disk reproduction')
    last=2000000000000
    started=time.monotonic()
    for i,line in enumerate((weights/'manifest.txt').read_text().splitlines()):
        tag,a,b,c=line.split();a,b,c=map(int,(a,b,c))
        enforce(tag==str(i).zfill(3) and last==a<b,'continuity')
        last=b
        h,t=rebuild(a,b,c)
        expected=(weights/(tag+'.hdr')).read_bytes(),(weights/(tag+'.dat')).read_bytes()
        enforce((h,t)==expected,tag)
        if i in {0,1,10,20,30,40,50,60,70,80,90,98,99}:
            report=capture(ab,str(weights/(tag+'.hdr')),str(weights/(tag+'.dat'))).decode()
            enforce('PASS ab boxes' in report and 'FAR passed' in report,'extended AB')
            print('AB',tag,report.splitlines()[-2:],flush=True)
        print(tag,hashlib.sha256(h+t).hexdigest(),len(cache),round(time.monotonic()-started,1),flush=True)
    enforce(last==2200000000000,'endpoint')
    print('all passed')
