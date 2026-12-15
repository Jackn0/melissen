"""Rerun T's n=13 boxes in disjoint slices, comparing the original split and leaf counters.
Run from the project run folder. No changes to the source data.
"""
import argparse,concurrent.futures as cf,gzip,os,subprocess as sp,tempfile,time
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
os.chdir(ROOT)
t0=time.monotonic()
ap=argparse.ArgumentParser()
ap.add_argument('--seconds',type=int,required=True)
ap.add_argument('--jobs',type=int,default=4)
ap.add_argument('--only',type=int,nargs='+',default=list(range(5,14)))
ap.add_argument('--slice',type=float,default=52.)
ap.add_argument('--reverse', action='store_true',help='start from the short slices')
ap.add_argument('--skip-log', type=Path,action='append',default=[],help='skip slices already checked elsewhere')
args=ap.parse_args()
def left():
    return t0+args.seconds-time.monotonic()
def say(*a):
    print(round(time.monotonic()-t0,3),*a,flush=True)
def need(ok,a):
    if not ok:raise ValueError(a)
def expected(m):
    src=Path("atlas")
    paths=[src/("n13_%d.log"%m)] if m<13 else [src/"n13_13_0.log",src/"n13_13_2500000.log"]
    origin=0
    for path in paths:
        last=0;lo=origin;prior=[0]*6
        for row in path.read_text().splitlines():
            v=row.split()
            need(v[0] in ('progress','done') and int(v[4])==origin and v[7]=='0',row)
            k=int(v[5]);now=float(v[16])
            if now-last>=args.slice or v[0]=='done':
                cur=list(map(int,v[8:14]))
                if k>lo:yield m,lo,k,tuple(a-b for a,b in zip(cur,prior)),now-last
                prior=cur;lo=k;last=now
        need(v[0]=='done',path)
        origin=lo
def one(task):
    m,start,end,counters,pred=task
    if left()<=1:return ('skip',task,0)
    for log in args.skip_log:
        for row in log.read_text().splitlines():
            v=row.split()
            if len(v)>=11 and v[1]=='ok' and tuple(map(int,v[2:5]))==(m,start,end):
                need(tuple(map(int,v[5:11]))==counters,row)
                return ('prior',task,0)
    with open(base/str(m),'rb') as f:
        f.seek(offsets[m,start])
        s=time.monotonic()
        try:
            res=sp.run([base/'check',str(m),'13','13','0',str(end-start)],stdin=f,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=max(.1,left()))
        except sp.TimeoutExpired:
            return ('timeout',task,time.monotonic()-s)
        row=res.stdout.decode().strip().splitlines()[-1]
        v=row.split()
        need(res.returncode==0 and v[:8]==['done',str(m),'13','13','0',str(end-start),str(end-start),'0'],(task,row))
        need(counters==tuple(map(int,v[8:14])),(task,row))
    return ('ok',task,time.monotonic()-s)
with tempfile.TemporaryDirectory(prefix='melissen_final_') as tmp:
    base=Path(tmp)
    cmd=[os.getenv('CXX','clang++'),'-std=c++17','-O3','-Wall','-Wextra','-ftrapv','atlas/fast.cpp','-o',base/'check']
    say('build',*cmd)
    sp.run(cmd,check=True,timeout=min(left(),45))
    tasks=[];offsets={}
    for m in args.only:
        work=list(expected(m))
        off=0
        with gzip.open("four/core%d.jsonl.gz"%m,"rb") as f,open(base/str(m),'wb') as raw:
            for _,start,end,_,_ in work:
                offsets[m,start]=off
                for i in range(start,end):
                    row=f.readline()
                    need(row.endswith(b'\n'),(m,i))
                    raw.write(row);off+=len(row)
            need(not f.read(1),m)
        say('input',m,work[-1][2],off,len(work))
        tasks+=work
    # Long jobs first. Every roughly 52 seconds we gain a certified complete slice.
    tasks.sort(key=lambda t:-t[-1])
    if args.reverse:tasks.reverse()
    say('totals',len(tasks),sum(t[-1] for t in tasks),'seconds reference',args.jobs,'workers')
    passed=[];failed=[]
    with cf.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        jobs=[pool.submit(one,t) for t in tasks]
        for j in cf.as_completed(jobs):
            try:
                status,task,elapsed=j.result()
            except Exception as e:
                say('ERROR',repr(e));failed.append(e);continue
            m,a,b,c,p=task
            if status in ('ok','prior'):passed.append(task)
            if status!='skip':say(status,m,a,b,*c,'actual',round(elapsed,3),'reference',round(p,2))
    for m in args.only:
        w=[t for t in passed if t[0]==m]
        say('subtotal',m,len(w),sum(t[2]-t[1] for t in w),sum(sum(t[3][1:]) for t in w))
    say('audited',len(passed),'of',len(tasks),'graphs',sum(t[2]-t[1] for t in passed),'leaves',sum(sum(t[3][1:]) for t in passed),'errors',len(failed))
    if failed:raise SystemExit(1)
    if len(passed)!=len(tasks):raise SystemExit(124)
    say('PASS all requested ranges')
