"""Python >=3.9. No dependencies for quick mode. --full needs c++17.
--full recompiles all principal interval certificates and rechecks the inputs.
All build products live in a fresh temporary directory. No writes to old runs.
"""
from pathlib import Path
from fractions import Fraction as F
from itertools import combinations
from concurrent.futures import ThreadPoolExecutor
import argparse, ast, json, sys, gzip, re, subprocess, tempfile, heapq
D=Path(__file__).resolve().parent
OLD=D.parent/'20261213T062805Z'
FOUR=OLD/'four'
sys.path.insert(0,str(FOUR))
import cores
PY=[sys.executable,'-B']
if not __debug__:raise SystemExit('Do not pass -O')
def lines(name):
    return (D/(name+'.log')).read_text().splitlines()
def table(out,req):
    seen={}
    for s in out:
        status,*xs=s.split()
        assert status=='OK'
        i,j,cut,a,b,c,d=map(int,xs[:-1])
        assert cut+1==a+b+c and (i,j) not in seen
        seen[i,j]=(cut,a,b,c,d)
    assert set(seen)==req
    return seen
def verifyTables():
    for name,req in [
      ('l160_checked',{(i,j) for i in range(10) for j in range(6)}),
      ('apex33',{(i,j) for i in range(12) for j in ([0,1,2,3,5,7] if i<4 else [0,1,4,6,8])}),
      ('apex35',{(i,j) for i in range(4) for j in range(10)})]:
        t=table(lines(name),req)
        if name=='l160_checked':
            old=lines('l160')
            assert [s.split()[1:3] for s in old if s.startswith('NO')]==[['6','4']]
            assert t==table([s for s in old if s.startswith('OK')]+lines('l160_64'),req)
        print(name,'PASS rows',len(t),'leaves',sum(v[0]+1 for v in t.values()))
    knots={129,136,144,145,148,153,156,160}
    seen=set()
    total=0
    for s in lines('mix32'):
        assert s.startswith('OK ')
        k,w,e,n,a,b,c,d=map(int,re.findall(r'\d+',s)[1:])
        assert n+1==a+b+c
        seen.add((k,w,e))
        total+=n+1
    assert len(lines('mix32'))==32 and seen=={(k,w,e) for k in knots for w in range(2) for e in range(2)}
    H=[(4,0,1,1,1)]; bends=[]
    for j in range(107):
        n,a,b,c,u=heapq.heappop(H);bends.append(n)
        assert u*u==a*b+b*c+c*a and n==a+b+c+2*u
        for x,y in [(a,b),(b,c),(a,c)]:
            v=x+y+u
            heapq.heappush(H,(x+y+n+2*v,x,y,n,v))
    assert {k for k in bends if 128<k<=160}==knots
    assert [bends[i-1] for i in (79,80,90,106,107)]==[124,129,144,160,168]
    print('mix32 PASS 32 rows, leaves',total,'L11 rank/bend',[(i,bends[i-1]) for i in (79,80,90,106,107)])
def graphs():
    total=0
    for m in range(3,11):
        data=cores.read(m)
        assert len(data)==cores.primitive(m)
        prev=()
        for graph in data:
            g=tuple(map(tuple,graph))
            assert prev<g and len(g)==2*m+1
            prev=g
            darts=cores.darts(g+((0,2,1),))
            assert cores.canonical(darts)==g
            adj=[set() for _ in range(m+3)]
            for a,b in darts: adj[a].add(b)
            # Check vertex links and every 3-cycle independently of generation.
            for i,N in enumerate(adj):
                assert len(N)>=4 and i not in N
                j=start=next(iter(N))
                visited=set()
                while j not in visited:
                    visited.add(j)
                    k=darts[i,j]
                    assert N & adj[j]=={k,darts[j,i]}
                    j=k
                assert j==start and visited==N
        total+=len(data)
    print('Rooted maps PASS',total,'simple links, no separating 3-cycle, canonical and distinct, Tutte counts')
def thin():
    # x-coordinates are rational multiples of sqrt(scale), y measured from wall 2.
    sets=[
    (1,[F(2,3),0,2,1],[F(1,9),1,1,F(1,4)],5),
    (2,[1,0,1,2],[F(1,2),1,F(1,2),1],6),
    (1,[F(4,3),1,0,2],[F(1,9),F(1,4),1,1],6)]
    for f,(scale,xx,rr,right) in zip(cores.read(4),sets):
        rr=[0]*3+rr;xx=[0]*3+xx
        yy=[2-r for r in rr]
        if scale==2:yy[5]=rr[5]
        E={tuple(sorted(e)) for face in f for e in combinations(face,2)}
        for i in range(3,7):
            assert ((0,i) in E)==(yy[i]+rr[i]==2 and xx[i]<=xx[3])
            assert ((1,i) in E)==(yy[i]+rr[i]==2 and xx[i]>=xx[3])
            assert ((2,i) in E)==(yy[i]==rr[i])
            for j in range(i+1,7):
                diff=(xx[i]-xx[j])**2*scale+(yy[i]-yy[j])**2-(rr[i]+rr[j])**2
                assert diff>=0 and ((i,j) in E)==(diff==0)
        assert xx[right]==2
    leaves=0
    for i,s in enumerate(lines('thin36')):
        k,n,d,base,power,lo,hi=map(int,re.findall(r'\d+',s))
        assert s.startswith('PASS') and k==i and base==2 and power==36
        assert min(lo,hi)>=2**36//100>0
        leaves+=n
    assert len(lines('thin36'))==3
    print('thin36 PASS strip coordinates, walls and tangencies, leaves',leaves)
def logs():
    verifyTables();thin()
    tot=0
    for i in range(4,10):
        s=lines('tc9_cap' if i==4 else f'tc9_{i}')[-1].split()
        n=cores.primitive(i)
        assert s[:3]==['PASS','m='+str(i),'n='+str(n)]
        assert int(s[3])+n==sum(map(int,s[4:10]))
        tot+=int(s[3])+n
    print('T PASS m=4..9 maps',sum(cores.primitive(i) for i in range(4,10)),'leaves',tot)
    wc=[s for s in lines('wc9') if s.startswith('PASS')]
    total=0
    assert len(wc)==len(lines('arc192'))==8
    for m,(s,r) in enumerate(zip(wc,lines('arc192')),3):
        n=cores.primitive(m)
        assert s.startswith(f'PASS {m} ') and r.startswith(f'OK K=192 m={m} graphs={n} ')
        stats=ast.literal_eval(s[s.index('{'):s.index('}')+1])
        assert stats['maps']==n
        assert n+stats['split']==sum(stats.get(k,0) for k in ['outside','small','gap0','gap2','gap8'])
        total+=n+stats['split']
    print('W PASS m=3..10 maps 38291 leaves',total,'L PASS m=3..10 maps 38291')
def cli(temp):
    import pack9
    app=D/'melissen9.pyz'
    pack9.bundle(temp/'clone.pyz')
    assert app.read_bytes()==(temp/'clone.pyz').read_bytes()
    def test(prog,params,n,path,baseline=False):
        subprocess.run(PY+[prog]+params+['-n',str(n),'--certify','--out',path],cwd=temp,check=True,stdout=subprocess.DEVNULL)
        if not baseline:
            subprocess.run(PY+[app,'verify',path/'layout.json','--compare',path/'certificate.json'],cwd=temp,stdout=subprocess.DEVNULL,check=True)
        b=json.loads((path/'certificate.json').read_text())
        assert b['exact_priority_replayed'] and b['all_walls_and_pairs_checked'] and not b['rational_witness_claimed_optimal']
        return b['prefix_certificate']['through_n'],b['ideal_greedy_optimal_within_proved_scope']
    params=['--sides','1','10','10']
    assert test(OLD/'greedy.py',params,41,temp/'old',True)==(37,False)
    assert test(app,params,40,temp/'demo')==(40,True)
    for fname in ['layout.json','certificate.json','layout.svg']:
        assert (D/'demo'/fname).read_bytes()==(temp/'demo'/fname).read_bytes()
    assert test(app,params,41,temp/'large')==(40,False)
    assert test(app,['--vertices','0','0','3','0','0','4'],40,temp/'right')[1] is False
    assert test(app,['--sides','1','1','1'],13,temp/'tie13')[1]
    assert not test(app,['--sides','1','1','1'],14,temp/'tie14')[1]
    tamper=json.loads((temp/'large'/'layout.json').read_text())
    tamper['optimality_proof']['covers_requested_n']=True
    (temp/'bad.json').write_text(json.dumps(tamper))
    p=subprocess.run(PY+[app,'verify',temp/'bad.json'],cwd=temp,capture_output=True)
    assert p.returncode!=0 and b'Optimality scope mismatch' in p.stderr
    print('CLI PASS 1,10,10: old 37 new 40; N=41 outside. 3-4-5, equilateral 13/14, false proof rejected.')
def full(name,work):
    td=work/name;td.mkdir()
    def proc(cmd,data=None):
        p=subprocess.run(cmd,cwd=td,input=data,stdout=subprocess.PIPE,check=True)
        return p.stdout.decode().splitlines()
    def build(src,dll=False):
        out=td/('guess.so' if dll else src.stem)
        flags=['-shared','-fPIC'] if dll else ['-fsanitize=undefined','-fno-sanitize-recover=undefined']
        proc(['c++','-O3','-std=c++17',*flags,src,'-o',out])
        return out
    if name=='tc9':
        proc(PY+[D/'recheck_tc.py','4'])
    elif name=='wc9':
        so=build(FOUR/'sector_guess.cpp',True)
        out=proc(PY+[D/'wc9.py',so,*map(str,range(3,11))])
        assert [s.split()[:2] for s in out if s.startswith('PASS')]==[['PASS',str(i)] for i in range(3,11)]
    elif name=='arc31':
        proc(PY+[OLD/'search'/'arc_pre.py',*map(str,range(3,11))])
        assert proc([build(D/'arc31.cpp'),'192',*[f'axis{i}.in' for i in range(3,11)]])==lines('arc192')
    elif name in ['verify18','chain21']:
        assert proc(PY+[D/(name+'.py')])==lines(name)
    else:
        inp=gzip.decompress((FOUR/'core4.jsonl.gz').read_bytes()) if name in ['thin36','thin38'] else None
        out=proc([build(D/(name+'.cpp'))],inp)
        ref=lines({'l160':'l160_checked','thin38':'thin38_checked'}.get(name,name))
        if name in ['l160','apex33','apex35']:
            assert [s.split()[:-1] for s in out]==[s.split()[:-1] for s in ref]
        else:assert out==ref
    print('Recomputed PASS',name,flush=True)
if __name__=='__main__':
    tasks=['tc9','wc9','l160','thin36','thin38','arc31','apex35','apex33','mix32','verify18','chain21']
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument('--full',action='store_true')
    a.add_argument('--jobs',type=int,default=2)
    a.add_argument('--only',nargs='+',choices=tasks)
    args=a.parse_args()
    with tempfile.TemporaryDirectory() as t:
        logs();cli(Path(t));graphs()
        if args.full or args.only:
            with ThreadPoolExecutor(args.jobs) as pool:
                list(pool.map(lambda k:full(k,Path(t)),args.only or tasks))
    print('PASS')

