"""Reproduce the T-root one-fifth proof from temporary builds and integer tests."""
from hashlib import sha256
import signal,tempfile,subprocess,sys,ast
from pathlib import Path
from collections import Counter
from ten import require,expect
ROOT=Path(__file__).resolve().parents[1]
SEARCH=ROOT/'search'
ATLAS=ROOT/'atlas'
def run():
    signal.alarm(1400)
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'large'
        cpp=SEARCH/'tlarge.cpp'
        print('large source',sha256(cpp.read_bytes()).hexdigest(),flush=True)
        subprocess.run(['clang++','-std=c++17','-O3','-fsanitize=undefined','-fno-sanitize-recover=undefined',cpp,'-o',exe],timeout=60,check=True)
        out=subprocess.run([exe],timeout=180,capture_output=True,check=True)
        require(out.stdout==(SEARCH/'tlarge.log').read_bytes(),'large log mismatch')
        print('exact matching tlarge.log',len(out.stdout.splitlines()),sha256(out.stdout).hexdigest(),flush=True)
        lib=Path(d)/'guess.so'
        subprocess.run(['clang++','-std=c++17','-O3','-fPIC','-shared',ATLAS/'guess.cpp','-o',lib],timeout=60,check=True)
        sys.path.insert(0,str(SEARCH))
        import tcore
        print('tcore source',sha256((SEARCH/'tcore.py').read_bytes()).hexdigest(),flush=True)
        tcore.setup(str(lib))
        ref={}
        for line in (SEARCH/'tcore.log').read_text().splitlines():
            if line.startswith('PASS'):ref[int(line.split()[1])]=ast.literal_eval(line[line.index('{'):line.index('}')+1])
        for m in range(4,9):
            stats=Counter()
            for f in tcore.cores.read(m):tcore.certify(f,m,stats)
            require(stats['maps']==expect(m)[1][m],"incomplete census")
            require(stats['maps']+stats['splits']==sum(stats[k] for k in ['outside','small','size','cut','gap0','gap2','gap8']),"incomplete cover")
            print("PASS",m,dict(stats),'exact log counts',dict(stats)==ref[m],flush=True)
    print("PASS",flush=True)
if __name__=='__main__':run()
