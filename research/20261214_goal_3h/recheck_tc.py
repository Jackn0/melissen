"""Independent regrouping of the triangle interval checks, round 37."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import gzip,sys,subprocess,tempfile
D=Path(__file__).resolve().parent
F=D.parent/'20261213T062805Z'/'four'
def run(job):
    exe,m,i,batch=job
    p=subprocess.run([str(exe),str(m),str(len(batch))],input=b''.join(batch),stdout=subprocess.PIPE,check=True)
    row=p.stdout.decode().splitlines()[-1].split()
    assert row[:3]==['PASS',f'm={m}',f'n={len(batch)}']
    return m,i,list(map(int,row[3:10])),int(row[10].split('=')[1])
with tempfile.TemporaryDirectory() as t:
    jobs=[]
    for name,sizes in [('tc9_cap',[4]),('tc9_debug',range(5,10))]:
        exe=Path(t)/name
        subprocess.run(['c++','-O3','-std=c++17','-fsanitize=undefined','-fno-sanitize-recover=undefined',str(D/(name+'.cpp')),'-o',str(exe)],check=True)
        for m in sizes:
            K={9:22,8:7,7:2}.get(m,1)
            data=gzip.decompress((F/f'core{m}.jsonl.gz').read_bytes()).splitlines(True)
            assert len(data)==[3,12,52,241,1173,5929][m-4]
            for i in range(K):jobs.append((exe,m,i,data[i::K]))
    with ThreadPoolExecutor(int(sys.argv[1]) if sys.argv[1:] else 5) as pool:
        results=list(pool.map(run,jobs[::-1]))
    for m in range(4,10):
        rows=[r for r in results if r[0]==m]
        counts=[sum(vec) for vec in zip(*(r[2] for r in rows))]
        depth=max(r[3] for r in rows)
        original=(D/('tc9_cap.log' if m==4 else f'tc9_{m}.log')).read_text().splitlines()[-1].split()
        assert original[3:11]==list(map(str,counts))+[f'depth={depth}']
        print('PASS',m,len(rows),'batches',counts,'depth',depth,flush=True)

