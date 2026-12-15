"""Optional clean-room build of both projects, using just the Mathlib search path.
All upstream modules are compiled from the pinned source subset under vendor/.
Requires Python >=3.9. Additional tests and module-by-module replays are in verify.sh.
"""
from concurrent.futures import ThreadPoolExecutor,wait,FIRST_COMPLETED
import hashlib, os, re, subprocess, time, tempfile, sys
from pathlib import Path

root=Path(__file__).resolve().parent.parent
os.chdir(root)
start=time.monotonic()
pin=root/'vendor/malfatti'
base=pin/'lean'
version=subprocess.check_output(['lean','--version'],text=True)
if 'version 4.34.1,' not in version:raise SystemExit('Lean 4.34.1 required')
print(version.strip(),flush=True)
def hashes(file,cwd):
    paths=[]
    for line in Path(file).read_text().splitlines():
        digest,s=line.split('  ',1)
        p=cwd/s
        if hashlib.sha256(p.read_bytes()).hexdigest()!=digest:raise ValueError(s)
        paths.append(p)
    return paths
vendor=hashes('upstream.sha256',pin)
sources=hashes('sources.sha256',root)
projects={'Bridge','Six','Independent','Definitions','Modules','Results'}
names={}
def add(p,cwd):
    module='.'.join(p.relative_to(cwd).with_suffix('').parts)
    if module in names:raise ValueError(module)
    names[module]=(p,cwd)
for p in vendor:
    if p.suffix=='.lean' and p.parent.name!='scripts':add(p,base)
for p in sources:
    if p.suffix=='.lean' and p.name!='Audit.lean':add(p,root)
for p in ['Statement','Review','Positive']:add(root/'Independent'/f'{p}.lean',root)
if len(names)!=332:raise ValueError(len(names))
dag={}
for m,(p,cwd) in names.items():
    imports=set(re.findall(r'^import (\S+)',p.read_text(),re.M))
    bad={i for i in imports if i not in names and not i.startswith('Mathlib.')}
    if bad:raise ValueError((m,bad))
    dag[m]=imports & names.keys()
search=[]
for path in os.environ.get('LEAN_PATH','').split(os.pathsep):
    if not path:continue
    d=Path(path).resolve()
    if any((d/lib).exists() or (d/(lib+'.olean')).exists() for lib in projects):continue
    if d.is_dir():search.append(str(d))
if not any((Path(d)/'Mathlib').is_dir() for d in search):
    raise SystemExit('Set LEAN_PATH to the result of lake env printenv LEAN_PATH in a built mathlib 4.34.1 checkout.')
Path('.build').mkdir(exist_ok=True)
Path('logs').mkdir(exist_ok=True)
out=Path(tempfile.mkdtemp(dir='.build',prefix='isolated-')).resolve()
print('Isolated build',out.relative_to(root),'filtered library search path entries',len(search),flush=True)
os.environ['LEAN_PATH']=os.pathsep.join([str(out),*search])
os.environ.pop('LEAN_SRC_PATH',None)
os.environ['LEAN_NUM_THREADS']=os.environ.get('MODULE_THREADS','2')
def run(cmd,cwd,log=None):
    res=subprocess.run(cmd,cwd=cwd,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    if log:(root/'logs'/log).write_text(res.stdout)
    if res.returncode or 'warning:' in res.stdout:
        print(res.stdout[:2500],flush=True)
        raise RuntimeError((cmd[-1],res.returncode))
    return res.stdout
def compile_one(m):
    begin=time.monotonic()
    p,cwd=names[m]
    args=['-Dpp.unicode.fun=true','-DautoImplicit=false','-DrelaxedAutoImplicit=false','-DmaxSynthPendingDepth=3'] if cwd==base else []
    target=out/p.relative_to(cwd).with_suffix('.olean')
    target.parent.mkdir(exist_ok=True,parents=True)
    run(['lean',*args,'-o',str(target),str(p.relative_to(cwd))],cwd)
    print('compiled',m,'seconds',round(time.monotonic()-begin,2),flush=True)
jobs=int(os.environ.get('BUILD_JOBS','4'))
remaining=set(names);ready=set();active={}
with ThreadPoolExecutor(max_workers=jobs) as pool:
    while remaining or active:
        available=sorted((m for m in remaining if dag[m]<=ready),
            key=lambda m:(m.startswith('Six.Tab') and '.Cell' in m,-names[m][0].stat().st_size))
        for m in available[:jobs-len(active)]:
            remaining.remove(m)
            active[pool.submit(compile_one,m)]=m
        if not active:raise RuntimeError('import cycle')
        for future in wait(active,return_when=FIRST_COMPLETED)[0]:
            future.result()
            ready.add(active.pop(future))
print('compiled all',len(ready),'modules in',round(time.monotonic()-start,2),'seconds',flush=True)
run(['lean','scripts/Audit.lean'],base,'isolated-upstream-audit.log')
run(['lean','tests/Negative.lean'],root)
ans=run(['lean','Audit.lean'],root,'isolated-axioms.log')
if Path('logs/axioms.log').is_file() and Path('logs/axioms.log').read_text()!=ans:raise RuntimeError('axiom logs differ')
review=run(['lean','tests/inspect.lean'],root,'isolated-inspect.log')
if 'inspection passed' not in review:raise RuntimeError('inspect')
print('PASS upstream audit, controls, main theorem axiom queries, declaration inspection',flush=True)
if '--fresh' in sys.argv:
    print('starting fresh kernel replay',flush=True)
    print(run(['leanchecker','--fresh','-v','Independent.Positive'],root,'isolated-fresh.log').strip(),flush=True)
    print('PASS fresh replay',flush=True)
print('PASS isolated verification. Total seconds',round(time.monotonic()-start,2),flush=True)
