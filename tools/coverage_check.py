"""Cross-check source closure and completed replays, module by module."""
from pathlib import Path
import re,sys,hashlib
def manifest(label):
    result = set()
    for line in Path('logs',label.replace('.','-')+'.sha256').read_text().splitlines():
        digest,p=line.split()
        raw=Path(p).read_bytes()
        if hashlib.sha256(raw).hexdigest()!=digest:raise SystemExit('changed '+p)
        result.add(p[:-5].replace('/','.'))
    return result
need=set().union(*(manifest(k) for k in sys.argv[1:]))
done={}
used=set()
for p in sorted(Path('logs').glob('T-*.log')):
    if not p.name.endswith(('-fresh.log','-kernel.log')):continue
    lines=p.read_text().splitlines()
    if len(lines)<3 or not lines[0].startswith('Begin '):continue
    m=lines[0].split()[1]
    if not (lines[-1].startswith('End '+m+' ') and ' exit=0 ' in lines[-1]):continue
    if p.name.endswith('-fresh.log'):
        if 'replaying '+m+' with --fresh' not in lines:continue
        batch=manifest(m)
    else:
        batch={l.split()[1] for l in lines if l.startswith('replaying ') and len(l.split())==2}
        if lines[1].startswith('batch kernel replay'):
            if lines[-2]!='kernel batches OK '+m+' '+str(len(batch)):raise SystemExit('batch '+m)
            files=Path('logs/replays',m.replace('.','-'))
            checked=set()
            for f in files.glob('*.log'):
                a=f.read_text().splitlines()
                if not a or a[-1]!='success '+str(len(a)-1):raise SystemExit('bad log '+str(f))
                for line in a[:-1]:
                    tag,name,count,ms=line.split()
                    if tag!='checked' or int(count)<0 or int(ms)<0:raise SystemExit(line)
                    checked.add(name)
            if checked!=batch:raise SystemExit('mismatch '+m)
    for x in batch&need:
        done[x]=str(p)
label=sys.argv[1].replace('.','-')
Path('logs/'+label+'.coverage').write_text(''.join(x+' '+done[x]+'\n' for x in sorted(done)))
print('source SHA-256 and successful kernel replay coverage',sys.argv[1:],len(done),'/',len(need))
missing=sorted(need-done.keys())
if missing:
    print('missing',len(missing),*missing[:15]);sys.exit(1)
print('verified all project modules in target closure. Six / upstream checked separately.')
