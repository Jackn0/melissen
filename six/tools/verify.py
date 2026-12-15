"""Rebuild from the Lean sources only. This script does not import any certificate generator."""
import concurrent.futures as cf
import datetime, hashlib, json, os, pathlib, re, subprocess, sys, tempfile, time
from pathlib import Path

os.chdir(Path(__file__).resolve().parents[1])
start=time.monotonic()
src=sorted(list(Path('Bridge').rglob('*.lean'))+list(Path('Six').rglob('*.lean')))
mods={'.'.join(p.with_suffix('').parts):p for p in src}
deps={}
ban=re.compile(r'\b(sorry|admit|axiom|unsafe|partial|native_decide|ofReduceBool|skipKernelTC|implemented_by|extern|macro|elab|run_cmd|bv_decide|setEnv|addDecl|Kernel\.addDecl|opaque)\b|\+\s*native\b')
queries=['Malfatti.melissen_four','Malfatti.Statement.exists_normalForm',
         'Malfatti.Statement.euclideanMelissen_iff']
for m,path in mods.items():
    raw=path.read_text()
    text=re.sub(r'/-.*?-/|--[^\n]*','',raw,flags=re.S)
    if ban.search(text):raise RuntimeError((m,'unexpected command',ban.search(text).group()))
    deps[m]=set(re.findall(r'^import ((?:Six|Bridge)\.[^\s]+)',text,flags=re.M))
    ctx=[]
    for line in text.splitlines():
        if line.startswith('set_option ') and line.split()[1] not in ['maxHeartbeats','maxRecDepth']:
            raise RuntimeError((m,line))
        if line.startswith('namespace '):ctx.append(line.split()[1])
        if line.startswith('end '):ctx.pop()
        h=re.match(r'^(?:@\[[^\]]+\]\s+)?(?:theorem|lemma)\s+(\S+)',line)
        if h:queries.append('.'.join(ctx+[h[1]]))
    if ctx:raise RuntimeError((m,ctx))
closure=set()
def visit(node):
    if node not in closure:
        closure.add(node)
        for dep in deps[node]:visit(dep)
visit("Six.Result")
if closure!=set(mods):raise RuntimeError(('unexpected unreachable modules',set(mods)-closure))
if len(set(queries))!=len(queries):raise RuntimeError('duplicate audit names')
audit='import Six.Result\n\n'+''.join('#print axioms '+name+'\n' for name in queries)
print('local modules',len(src),'audit queries',len(queries),'static checks passed',flush=True)
if '--prepare' in sys.argv:
    Path('Audit.lean').write_text(audit)
    files=src+[Path('Audit.lean'),Path('lean-toolchain'),Path('upstream.sha256')]
    Path('sources.sha256').write_text(''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+str(p)+'\n' for p in files))
    raise SystemExit
if Path('Audit.lean').read_text()!=audit:raise RuntimeError('audit file differs from theorem list')
for l in Path('sources.sha256').read_text().splitlines():
    h,p=l.split('  ',1)
    if hashlib.sha256(Path(p).read_bytes()).hexdigest()!=h:raise RuntimeError(('hash mismatch',p))
if len(Path('sources.sha256').read_text().splitlines())!=len(src)+3:raise RuntimeError('hash list incomplete')
outdir=Path('.build')
outdir.mkdir(exist_ok=True)
out=Path(tempfile.mkdtemp(dir=outdir,prefix='clean-')).resolve()
Path('logs').mkdir(exist_ok=True)
print('fresh output',out.relative_to(Path.cwd()),flush=True)
prev=os.environ.get('LEAN_PATH','')
if not prev:raise RuntimeError('set LEAN_PATH via the pinned upstream build')
os.environ['LEAN_PATH']=str(out.resolve())+os.pathsep+prev
os.environ['LEAN_NUM_THREADS']=os.environ.get('MODULE_THREADS','2')
def run(cmd,log=None):
    begin=time.monotonic()
    ret=subprocess.run(cmd,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    print('$',' '.join(str(x) for x in cmd),'exit',ret.returncode,'seconds',round(time.monotonic()-begin,2),flush=True)
    if log:Path('logs',log).write_text(ret.stdout)
    if not log or ret.returncode:
        if ret.stdout:print(ret.stdout[:4000],flush=True)
    if ret.returncode or 'warning:' in ret.stdout:raise RuntimeError(cmd)
    return ret.stdout
def build(m):
    p=mods[m]
    o=out/p.with_suffix('.olean')
    o.parent.mkdir(exist_ok=True,parents=True)
    run(['lean','-o',o.relative_to(Path.cwd()),p])

threads=int(os.getenv('BUILD_JOBS','4'))
left=set(mods);completed=set();inflight={}
with cf.ThreadPoolExecutor(max_workers=threads) as pool:
    while left or inflight:
        ready=sorted((m for m in left if deps[m] <= completed),
                     key=lambda m:(m.startswith('Six.Tab') and '.Cell' in m,-mods[m].stat().st_size))
        for m in ready[:threads-len(inflight)]:
            inflight[pool.submit(build,m)]=m
            left.remove(m)
        if not inflight:raise RuntimeError('dependency cycle')
        for future in cf.wait(inflight,return_when=cf.FIRST_COMPLETED)[0]:
            future.result()
            completed.add(inflight.pop(future))
print('compiled',len(completed),'modules, build seconds',round(time.monotonic()-start,2),flush=True)
ans=run(['lean','Audit.lean'],'axioms.log')
hits=re.findall(r"'([^\n]+?)' depends on axioms:\s*\[([^\]]*)\]|'([^\n]+?)' does not depend on any axioms",ans)
if len(hits)!=len(queries) or {a or c for a,b,c in hits}!=set(queries):
    raise RuntimeError('unexpected axiom output')
permitted={'propext','Classical.choice','Quot.sound'}
for a,b,c in hits:
    if b and not {x.strip() for x in b.split(',')} <= permitted:raise RuntimeError((a,b,c))
print('axioms audit passed',len(queries),'declarations',flush=True)
os.environ['LEAN_NUM_THREADS']=os.environ.get('REPLAY_THREADS','3')
replay=run(['leanchecker','-v','Six','Bridge'],'local-replay.log')
got=set(re.findall(r'^replaying (\S+)',replay,re.M))
if got!=completed:raise RuntimeError(('replay coverage',completed-got,got-completed))
print('kernel replay passed',len(got),'modules',flush=True)
if '--fresh' in sys.argv:
    run(['leanchecker','--fresh','-v','Six.Result'],'all-replay.log')
    print('fresh environment replay passed',flush=True)
print('PASS, elapsed seconds',round(time.monotonic()-start,2),flush=True)

