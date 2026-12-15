"""Independent census of m=13; root 13 UBSan windows; W12 exact selected branches."""
import json,gzip,sys,signal,subprocess,tempfile,ctypes as C
from pathlib import Path
from hashlib import sha256
from collections import Counter
from fast_slices import expect,require,HERE,ROOT,F,A,build

def main():
    signal.alarm(480)
    counts,primitive=expect(13)
    print("rooted",counts,"indecomposable",primitive,flush=True)
    with tempfile.TemporaryDirectory() as d:
        work=Path(d);census=work/"census";fast=work/"fast";sec=work/"sector.so"
        build(HERE/'fast_census.cpp',census)
        build(A/'fast.cpp',fast)
        build(F/'sector_guess.cpp',sec,True)
        n=13;size=primitive[n];fn=F/"core13.jsonl.gz"
        print("input",n,sha256(fn.read_bytes()).hexdigest(),flush=True)
        marks={j for x in (0,size//3,2500000-8,2*size//3,size-16) for j in range(x,x+16)}
        p=subprocess.Popen([census,str(n),str(size)],stdin=subprocess.PIPE)
        rows=[]
        try:
            with gzip.open(fn,"rb") as file:
                for i,line in enumerate(file):
                    p.stdin.write(line)
                    if i in marks:rows.append(line)
            p.stdin.close()
            require(p.wait(timeout=90)==0,"bad graph inventory")
        finally:
            if p.poll() is None:p.kill();p.wait()
        require(len(rows)==len(marks),"root slice")
        res=subprocess.run([fast,"13","13","13"],input=b"".join(rows),capture_output=True,check=True,timeout=60)
        print("UBSan root slice",res.stdout.decode().strip(),flush=True)
        words=res.stdout.decode().splitlines()[-1].split()
        require(words[:8]==["done","13","13","13","0",str(len(rows)),str(len(rows)),"0"],"count")
        require(int(words[8])+len(rows)==sum(map(int,words[9:14])),"root cover")
        sys.path.insert(0,str(A));sys.path.insert(0,str(F))
        import w12,sector
        sector.dll=C.CDLL(str(sec))
        sector.dll.predict.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_int,C.POINTER(C.c_double)]
        c=Counter()
        fn=F/"core12.jsonl.gz"
        print("input",12,sha256(fn.read_bytes()).hexdigest(),flush=True)
        with gzip.open(fn,'rt') as file:
            for i,line in enumerate(file):
                if i%97==0:w12.proof(tuple(map(tuple,json.loads(line))),c)
        require(i+1==primitive[12],"W12 total")
        require(c["core"]==1+i//97 and c["core"]+c["split"]==c["radius"]+c["area"],"W slice")
        print("W12 1 of every 97",dict(c),"PASS",flush=True)

if __name__=="__main__":main()
