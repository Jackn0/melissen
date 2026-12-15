"""Run stock Lean.Kernel.Environment.replay in groups. No evaluation of the
certificate outside the kernel. Each module must be checked exactly once.
All dependencies in other batches are independently replayed as well."""
from pathlib import Path
import os,sys,re,concurrent.futures as futures,subprocess,time
from collections import Counter
base=sys.argv[1]
dir=Path(base.replace('.','/'))
tag=base.replace('.','-')
part=Path('logs','replays',tag)
part.mkdir(parents=True,exist_ok=True)
def src(m):return Path(m.replace('.','/')+'.lean')
scope={base+'.'+p.stem for p in dir.glob('*.lean')}
deps={}
for m in scope:
    with src(m).open() as f:
        ds=[]
        for row in f:
            if row.startswith('import '):ds.append(row.split()[1])
            elif ds:break
    assert ds,m
    deps[m]=ds
batches=[]
seen=set()
def visit(m):
    if m not in scope or m in seen:return
    seen.add(m)
    for d in deps[m]:visit(d)
    queue.append(m)
def flush():
    if queue:batches.append(list(queue));queue.clear()
queue=[]
if 'Tab' in base:
    for m in sorted(scope):
        if '.Bundle' in m:visit(m);flush()
    visit(base+'.Book')
    visit(base+'.Full')
    flush()
    control='jobs'+base.split('.')[1][3:]+'k'
else:
    for m in sorted(scope):
        if '.Unit' in m:visit(m)
        if len(queue)>=18:flush()
    for m in sorted(scope):visit(m)
    flush()
    control='jobsf10k'
assert seen==scope,(base,len(seen),len(scope))
# A few large pages in the same worker can form a long serial tail.
# Use completed compilation timings as a scheduling hint. Each sub-batch
# still has every prerequisite present and replays exactly its own constants.
if base.startswith("T.Tab"):
    prefix='ten' if 'Tab10' in base else 'nine'
    file=Path("logs",prefix+base.split(".C")[-1]+".log")
else:file=Path("logs/fast10.log")
cost={}
if file.is_file():
    for line in file.read_text().splitlines():
        a=line.split()
        if len(a)==5 and a[2] in scope:cost[a[2]]=max(2.,float(a[4]))
def estimate(m):return cost.get(m,10.)
queue=[]
for block in batches:
    partq=[];weight=0
    for m in block:
        partq.append(m);weight+=estimate(m)
        if weight>=215. or len(partq)>=9:
            queue.append(partq);partq=[];weight=0
    if partq:queue.append(partq)
batches=sorted(queue,key=lambda group: -sum(map(estimate,group)))
tokens=Counter()
def one(i):
    mods=batches[i]
    ext=sorted({d for m in mods for d in deps[m]}-set(mods))
    out=part/(str(i)+'.log')
    cmd=['lean','--run','tools/ReplayBatch.lean',*ext,'--',*mods]
    with out.open('w') as f:
        b=time.monotonic()
        a=subprocess.run(cmd,stdout=f,stderr=subprocess.STDOUT,env={**os.environ,'LEAN_NUM_THREADS':'1'})
    rows=out.read_text().splitlines()
    if a.returncode or not rows or rows[-1]!='success '+str(len(mods)):
        print(base,i,'error',a.returncode,rows[-6:],flush=True)
        raise RuntimeError(mods[-1])
    table=[x.split() for x in rows[:-1]]
    assert [x[1] for x in table if len(x)==4 and x[0]=='checked']==mods
    print(time.strftime('%F %T'),i,len(mods),sum(int(t[2]) for t in table),round(time.monotonic()-b,1),flush=True)
    return table
print('batch kernel replay',base,len(scope),'modules',len(batches),'batches',flush=True)
p=Path('logs',control)
k=0;busy=set()
with futures.ThreadPoolExecutor(max_workers=12) as pool:
    while k<len(batches) or busy:
        lim=min(12,int(p.read_text()) if p.exists() else int(os.getenv('REPLAY_JOBS','2')))
        while len(busy)<lim and k<len(batches):
            busy.add(pool.submit(one,k));k+=1
        if not busy:time.sleep(10);continue
        done,busy=futures.wait(busy,return_when=futures.FIRST_COMPLETED)
        for f in done:
            for _,m,num,ms in f.result():
                tokens[m]+=1
assert tokens==Counter(scope)
for m in sorted(tokens):print('replaying',m)
print('kernel batches OK',base,len(tokens),flush=True)
