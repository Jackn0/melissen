"""Check full graph census and bounded samples of native angles and W11 corrections."""
import gzip,sys,subprocess,tempfile,signal,json
from pathlib import Path
from collections import Counter
from hashlib import sha256
from ten import expect,require
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
F=ROOT/'four'
A=ROOT/'atlas'

def build(src,exe,lib=False):
    flags=['-ftrapv','-shared','-fPIC'] if lib else ['-fsanitize=undefined','-fno-sanitize-recover=all']
    subprocess.run(['clang++','-std=c++17','-O3','-Wall','-Wextra',*flags,src,'-o',exe],check=True,timeout=60)

def main():
    signal.alarm(720)
    _,counts=expect(12)
    print('independent inventory',counts,flush=True)
    with tempfile.TemporaryDirectory() as d:
        work=Path(d)
        census=work/'census';fast=work/'fast';guess=work/'guess.so';sec=work/'sector.so'
        build(HERE/'fast_census.cpp',census)
        build(A/'fast.cpp',fast);build(A/'guess.cpp',guess,True);build(F/'sector_guess.cpp',sec,True)
        samples={}
        for m in range(5,13):
            fn=F/f'core{m}.jsonl.gz';size=counts[m]
            marks={j for x in (0,size//3,2*size//3,size-12) for j in range(x,min(x+12,size))}
            print("input",m,sha256(fn.read_bytes()).hexdigest(),flush=True)
            # Decompress to a bounded pipe; no bulk graph array or temporary copy.
            p=subprocess.Popen([census,str(m),str(size)],stdin=subprocess.PIPE)
            samples[m]=[]
            try:
                with gzip.open(fn,"rb") as file:
                    for i,line in enumerate(file):
                        p.stdin.write(line)
                        if i in marks:samples[m].append(line)
                p.stdin.close()
                require(p.wait(timeout=90)==0,"bad graph inventory")
            finally:
                if p.poll() is None:
                    p.kill();p.wait()
        for m in range(5,13):
            rows=samples[m]
            res=subprocess.run([fast,str(m),str(max(m,11)),"12"],input=b''.join(rows),capture_output=True,check=True,timeout=60)
            words=res.stdout.decode().splitlines()[-1].split()
            require(words[:8]==['done',str(m),str(max(11,m)),'12','0',str(len(rows)),str(len(rows)),'0'],"slice count")
            totals=list(map(int,words[8:14]))
            require(len(rows)+totals[0]==sum(totals[1:]),"slice cover")
            print("UBSan slice",res.stdout.decode().strip(),flush=True)
        sys.path.insert(0,str(A));sys.path.insert(0,str(F))
        import root,angle,sector,ctypes as C
        root.setup(str(guess))
        for m in range(5,13):
            f=tuple(tuple(map(tuple,json.loads(r))) for r in samples[m])
            c=Counter()
            for graph in f:root.run(graph,m,max(11,m),12,c)
            require(c['graphs']==len(f),"original slice")
            print("Python original exact 76/52 bit",m,dict(c),flush=True)
        sector.dll=C.CDLL(str(sec))
        sector.dll.predict.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_int,C.POINTER(C.c_double)]
        angle.load=lambda m:[tuple(map(tuple,json.loads(r))) for r in samples[m]]
        angle.run(11,12,True,False)
    print("PASS",flush=True)

if __name__=='__main__':main()
