import re,os,sys,time,subprocess,concurrent.futures as cf
from pathlib import Path
root=Path(os.environ.get('OUTDIR','.out'))
os.environ['LEAN_NUM_THREADS']=os.environ.get('MTHREAD','2')
def obj(m):return root/(m.replace('.','/')+'.olean')
def src(m):return Path(m.replace('.','/')+'.lean')
deps={}
def addmod(m):
    if m in deps:return
    deps[m]=set(re.findall(r'^import (T\.[^\s]+)',src(m).read_text(),flags=re.M))
    for dep in deps[m]:addmod(dep)
for m in sys.argv[1:]:addmod(m)
def run(m):
    dst=obj(m)
    dst.parent.mkdir(exist_ok=True,parents=True)
    if dst.exists() and dst.stat().st_mtime>max(p.stat().st_mtime for p in [src(m)]+list(map(obj,deps[m]))):return
    t=time.monotonic()
    a=subprocess.run(['lean','-o',dst,src(m)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    Path('logs',m+'.log').write_bytes(a.stdout)
    print(time.strftime('%F %T'),m,a.returncode,round(time.monotonic()-t,2),flush=True)
    if a.returncode:
        if dst.exists():dst.unlink()
        print(a.stdout.decode(errors='replace')[:1800],flush=True)
        raise RuntimeError(m)
jobs=int(os.environ.get('JOBS','5'))
left=set(deps)
done=set()
busy={}
def priority(m):
    name=m.split('.')[-1]
    rank=next((i for i,s in enumerate(['Nodes0_','Data0','Book','Nodes','Data','Next','Step','Complete','Check','Exhaustive']) if name.startswith(s)),10)
    return rank,m
print('building',len(left),'modules',jobs,'jobs',flush=True)
with cf.ThreadPoolExecutor(max_workers=jobs) as pool:
    while left or busy:
        for m in sorted(left,key=priority):
            control=Path('logs','parallel'+os.environ.get('BUILDID',''))
            if len(busy)>=(min(jobs,int(control.read_text())) if control.exists() else jobs):break
            if deps[m]<=done:
                left.remove(m);busy[pool.submit(run,m)]=m
        if not busy:raise ValueError(left)
        for f in cf.wait(busy,return_when=cf.FIRST_COMPLETED).done:
            f.result();done.add(busy.pop(f))
print('ok',len(done),flush=True)
