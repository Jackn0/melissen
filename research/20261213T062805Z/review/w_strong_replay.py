"""Repeat the W positives and auxiliary certificates, compare exact stdout bytes."""
from pathlib import Path
from hashlib import sha256
import sys,subprocess,tempfile
ROOT=Path(__file__).resolve().parents[1]/'search'
def replay():
    with tempfile.TemporaryDirectory(dir=Path(__file__).parent) as tmp:
        for source,runs in [
            ('wedge_quarter.py',[('wq.log',[],60)]),
            ('wedge_thin.py',[('wt.log',[],60)]),
            ('strip_aux.cpp',[('aux1.log',['1','5','650'],60),('aux2.log',['2','3600','1065'],60)]),
            ('wedge_finite.cpp',[('wc_finite.log',[],120)]),
            ('wedge_compact.cpp',[('wc_all.log',['all'],1200)])]:
            file=ROOT/source
            print('source',source,sha256(file.read_bytes()).hexdigest(),flush=True)
            if file.suffix=='.py':
                cmd=[sys.executable,'-B',file]
            else:
                cmd=[Path(tmp)/file.stem]
                subprocess.run(['clang++','-std=c++17','-Wall','-O3','-fsanitize=undefined','-fno-sanitize-recover=undefined',file,'-o',*cmd],check=True,timeout=90)
            for log,args,limit in runs:
                out=subprocess.run([*cmd,*args],stdout=subprocess.PIPE,check=True,timeout=limit).stdout
                assert out==(ROOT/log).read_bytes(),log
                print('exact replay',log,sha256(out).hexdigest(),out.splitlines()[-1].decode(),flush=True)
        print('PASS',flush=True)
if __name__=='__main__':replay()
