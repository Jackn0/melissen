"""Build the certified s-dependent positive mass and signed Fourier bins."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import argparse,os,sys,subprocess,tempfile
from chords import combine,read
base=Path(__file__).resolve().parent
output=base/'weights'
output.mkdir(exist_ok=True)
SRC=base.parent.parent/'search'
def compile_src(folder,name,path,*extra):
    binary=folder/name
    subprocess.run(['clang++','-std=c++17','-O3','-Wall','-Wextra','-ftrapv',*extra,str(path),'-o',str(binary)],timeout=60,check=True)
    return binary
def grid():
    a=1305686728000
    parts=[]
    for b,n,direct in [(1312,14,True),(1320,16,False),(1340,20,False),(1370,15,False),(1420,16,False),(1800,95,False),(1900,32,False),(2000,50,False)]:
        e=b*10**9; v=[a+(e-a)*k//n for k in range(n+1)]
        for i in range(n):parts.append((v[i],v[i+1],None if direct else (v[i+2] if i+2<=n else v[i-1])))
        a=e
    return parts
def measures(path,exe,converter,a,b):
    raw=path/f'{a}_{b}.raw';bins=path/f'{a}_{b}.bins'
    with raw.open('w') as f:
        subprocess.run([str(exe),str(a),str(b)],timeout=60,check=True,stderr=subprocess.PIPE,stdout=f)
    subprocess.run([str(converter),str(raw),str(base/'disks.dat'),str(bins),'512','1024'],timeout=60,check=True,stdout=subprocess.PIPE)
    if a==b:
        result=read(raw,bins)
    else:
        with raw.open() as f:result=f.readline(),bins.read_bytes()
    raw.unlink();bins.unlink()
    return result
def task(name):
    index=int(name[:3]);a,b,c=grid()[index]
    for x in name[3:]:
        mid=(a+b)//2
        if x=='0':b=mid
        elif x=='1':a=mid
        else:raise ValueError(name)
        if c:c=b+(b-a) if b+(b-a)<=2*10**12 else a-(b-a)
    return name,a,b,c
def main():
    ar=argparse.ArgumentParser()
    ar.add_argument('--workers',type=int,default=2)
    ar.add_argument('--out',type=Path,default=output)
    ar.add_argument('--split',action='store_true')
    ar.add_argument('names',nargs='*')
    opts=ar.parse_args()
    opts.out.mkdir(exist_ok=True)
    names=opts.names or [f'{k:03d}' for k in range(len(grid()))]
    if opts.split:
        if not opts.names:raise ValueError('specify parent names')
        names=[n+k for n in names for k in ('0','1')]
    tasks=[task(n) for n in names]
    if not opts.names:
      (opts.out/'manifest.txt').write_text(''.join(f'{n} {a} {b} {c or 0}\n' for n,a,b,c in tasks))
    with tempfile.TemporaryDirectory() as p:
      folder=Path(p)
      coeff=compile_src(folder,'points',base/'lambda.cpp','-DTERMS=2400')
      later=compile_src(folder,'points2',base/'lambda.cpp','-DTERMS=1240')
      converter=compile_src(folder,'converter',SRC/'hs_convert.cpp')
      disks=compile_src(folder,'disks',base/'disks.cpp')
      data=subprocess.run([str(disks)],timeout=30,check=True,capture_output=True).stdout
      if data!=(base/'disks.dat').read_bytes():raise RuntimeError("disk table")
      cache={}
      with ThreadPoolExecutor(max_workers=opts.workers) as executor:
        def job(a,b):
            if (a,b) not in cache:
                exe=coeff if a<1420*10**9 else later
                cache[a,b]=executor.submit(measures,folder,exe,converter,a,b)
            return cache[a,b]
        def submit(a,b,c):
            return [job(k,k) for k in (a,b,c)] if c else [job(a,b)]
        runs=[submit(a,b,c) for n,a,b,c in tasks]
        for run,(n,a,b,c) in zip(runs,tasks):
            h=opts.out/(n+'.headtmp');f=opts.out/(n+'.datatmp')
            if c:
                combine(*(j.result() for j in run),h,f)
            else:
                head,table=run[0].result()
                h.write_text(head);f.write_bytes(table)
            f.replace(opts.out/(n+'.dat'))
            h.replace(opts.out/(n+'.hdr'))
            print(n,a,b,c or 0,flush=True)
if __name__=='__main__':main()
