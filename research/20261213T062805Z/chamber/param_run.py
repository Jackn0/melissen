"""Parallel replay of mixed (a,b) proof for a list of parameter files."""
from concurrent.futures import ThreadPoolExecutor,as_completed
import argparse,hashlib,os,subprocess,time,tempfile,sys
from pathlib import Path
here=Path(__file__).resolve().parent
data=here.parent/'review'/'cusp'/'weights'
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('ids',nargs='*')
    parser.add_argument('--threads',type=int,default=3)
    parser.add_argument('--wait',action='store_true')
    parser.add_argument('--manifest',type=Path,default=data/'manifest.txt')
    opts=parser.parse_args()
    names=opts.ids or [s.split()[0] for s in opts.manifest.read_text().splitlines() if s.strip()]
    with tempfile.TemporaryDirectory() as work:
        exe=Path(work)/'ab'
        subprocess.run([os.environ.get('CXX','clang++'),'-std=c++17','-O3','-Wall','-Wextra','-ftrapv',str(here/'param.cpp'),'-o',exe],check=True,timeout=60)
        def worker(name):
            inp=data/(name+'.hdr')
            table=data/(name+'.dat')
            end=time.monotonic()+300
            while opts.wait and not inp.exists() and time.monotonic()<end:
                time.sleep(1)
            hdr=inp.read_bytes()
            a,b,l,r=map(int,hdr.split())
            key=hashlib.sha256(hdr+table.read_bytes()).hexdigest()
            result=subprocess.run([exe,inp,table],capture_output=True,text=True,timeout=180)
            if result.returncode or 'PASS ab boxes' not in result.stdout:
                return f'FAIL {name} {a} {b} {key} {result.returncode} {" ".join(result.stderr.split())}', False
            return f'PASS {name} {a} {b} {key} {" ".join(result.stdout.split())}', True
        with ThreadPoolExecutor(max_workers=opts.threads) as pool:
            runs=[pool.submit(worker,n) for n in names]
            errors=0
            for f in as_completed(runs):
                line,ok=f.result()
                print(line,flush=True)
                errors+=int(not ok)
            if errors:return 1
    return 0
if __name__=='__main__':sys.exit(main())
