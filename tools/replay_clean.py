"""Replay a clean source closure. Never reuse the packaged execution logs."""
from pathlib import Path
import re,os,subprocess,sys
target=sys.argv[1]
def run(*cmd):
    print('+',*cmd,flush=True)
    subprocess.run(cmd,check=True)
def modules(name):
    return {s.split('  ')[1][:-5].replace('/','.') for s in
        Path('logs',name.replace('.','-')+'.sha256').read_text().splitlines()}
scope=modules(target)
if 'T.Seven' in scope:
    if target!='T.Seven':
        subprocess.run([sys.executable,'-B','tools/audit.py','T.Seven'],
                       env={**os.environ,'SCAN_ONLY':'1'},check=True)
    run('bash','tools/fresh.sh','T.Seven')
    scope-=modules('T.Seven')
groups=set()
for mod in scope:
    h=re.match(r'^(T\.(?:Tab8|Fast8|Fast9|Tab(?:9|10)\.C[0-9]+|Fast10\.C[0-9]+|Mal[0-9]+|Quad[WP][0-9]+|FiveP[0-9]+|Sector[0-3]))\.',mod)
    groups.add(h[1] if h else mod)
for g in sorted(groups):
    run('bash','tools/replay_portable.sh',g)
