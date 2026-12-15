"""Static closure and Lean axiom audit. All proof checking is done by Lean."""
from pathlib import Path
import hashlib,re,sys,os,subprocess,time
ban=re.compile(r"\b(sorry|admit|axiom|unsafe|partial|native_decide|ofReduceBool|skipKernelTC|implemented_by|extern|macro|elab|run_cmd|bv_decide|setEnv|addDecl|opaque)\b|\+\s*native\b")
targets=sys.argv[1:]
label=targets[0].replace('.','-')
mods={};queries=[]
def visit(m):
    if m in mods:return
    path=Path(m.replace('.','/')+'.lean')
    data=path.read_bytes()
    mods[m]=hashlib.sha256(data).hexdigest()+'  '+str(path)
    raw=data.decode()
    source=re.sub(r'/-.*?-/|--[^\n]*','',raw,flags=re.S)
    if ban.search(source):raise RuntimeError((m,ban.search(source).group()))
    for dep in re.findall(r'^import (T\.[^\s]+)',source,flags=re.M):visit(dep)
    ctx=[]
    for line in source.splitlines():
        if line.startswith('set_option ') and line.split()[1] not in ['maxHeartbeats','maxRecDepth']:
            raise RuntimeError((m,line))
        if line.startswith('namespace '):ctx.append(line.split()[1])
        if line.startswith('end '):ctx.pop()
        h=re.match(r'^(?:@\[[^\]]+\]\s+)?(?:theorem|lemma)\s+(\S+)',line)
        if h:queries.append('.'.join(ctx+[h[1]]))
    if ctx:raise RuntimeError((m,ctx))
for m in targets:visit(m)
print('Static source audit',targets,'modules',len(mods),'public named proofs',len(queries),flush=True)
assert len(queries)==len(set(queries))
Path('logs',label+'.sha256').write_text(''.join(mods[k]+'\n' for k in sorted(mods)))
q=Path('tests','Inspect'+label.replace('-','')+'.lean')
q.write_text(''.join('import '+m+'\n' for m in targets)+''.join('#print axioms '+n+'\n' for n in queries))
if os.environ.get('SCAN_ONLY')=='1':sys.exit(0)
for m in mods:
    p=Path('logs',m+'.log')
    if p.exists() and ('warning:' in p.read_text() or 'error:' in p.read_text()):
        raise ValueError((m,p.read_text()[:240]))
a=subprocess.run(['lean',q],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
Path('logs',label+'-axioms.log').write_text(a.stdout)
if a.returncode:print('\n'.join(s for s in a.stdout.splitlines() if 'error' in s)[:950]);sys.exit(a.returncode)
hits=re.findall(r"'([^\n]+?)' depends on axioms:\s*\[([^\]]*)\]|'([^\n]+?)' does not depend on any axioms",a.stdout)
assert len(queries)==len(hits) and {x or z for x,y,z in hits}==set(queries)
allowed={'propext','Classical.choice','Quot.sound'}
for x,y,z in hits:
    if y:assert {k.strip() for k in y.split(',')}<=allowed,(x,y)
print('Axiom audit OK',len(hits),'including',queries[-1],flush=True)
