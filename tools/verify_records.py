"""Offline consistency of submitted records. For a new Lean run use verify.sh without --records."""
import tempfile,re,os,sys,subprocess
from pathlib import Path
root=Path.cwd()
mod=sys.argv[1]
if not re.fullmatch(r'T(\.[A-Za-z][A-Za-z0-9_]*)+',mod):raise ValueError(mod)
tag=mod.replace('.','-')
src=root/'logs'
with tempfile.TemporaryDirectory() as tmp:
    p=Path(tmp)
    (p/'logs').mkdir()
    (p/'tests').mkdir()
    (p/'T').symlink_to(root/'T')
    for pattern in ('T-*-fresh.log','T-*-kernel.log','T-Seven.sha256','replays'):
        for f in src.glob(pattern):
            (p/'logs'/f.name).symlink_to(f)
    if (p/'logs'/(tag+'.sha256')).is_symlink():(p/'logs'/(tag+'.sha256')).unlink()
    subprocess.run([sys.executable,'-B',root/'tools/audit.py',mod],cwd=p,
                   env={**os.environ,'SCAN_ONLY':'1'},check=True)
    manifest=tag+'.sha256'
    assert (p/'logs'/manifest).read_bytes()==(src/manifest).read_bytes(),'source manifest mismatch'
    test=p/'tests'/('Inspect'+tag.replace('-','')+'.lean')
    queries=set(re.findall(r'^#print axioms (\S+)',test.read_text(),flags=re.M))
    raw=(src/(tag+'-axioms.log')).read_text()
    assert 'error:' not in raw
    hits=re.findall(r"'([^\n]+?)' depends on axioms:\s*\[([^\]]*)\]|'([^\n]+?)' does not depend on any axioms",raw)
    assert len(queries)==len(hits) and {x or z for x,y,z in hits}==queries
    used={a.strip() for x,y,z in hits if y for a in y.split(',')}
    assert used <= {'propext','Classical.choice','Quot.sound'},used
    print('Recorded axiom lists',len(queries),sorted(used),flush=True)
    subprocess.run([sys.executable,'-B',root/'tools/coverage_check.py',mod],cwd=p,check=True)
    record=p/'logs'/(tag+'.coverage')
    if (src/record.name).is_file():
        assert record.read_bytes()==(src/record.name).read_bytes(),'mismatch in coverage records'
    print('Offline records consistent. This did not run Lean.')
