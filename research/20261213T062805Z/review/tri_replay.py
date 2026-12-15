"""UBSan full replay of the triangular octahedron C++ certificates."""
from pathlib import Path
import tempfile,subprocess
from hashlib import sha256
ROOT=Path(__file__).resolve().parents[1]/'search'


def replay():
    with tempfile.TemporaryDirectory() as tmp:
        for source,batches in [
          ('strip_aux',[('aux1.log',['1','5','650'],30),('aux2.log',['2','3600','1065'],30)]),
          ('tri_finite',[('tc_finite.log',[],120)]),
          ('tri_compact',[('tc_narrow.log',['narrow','6','42'],1600),('tc_broad.log',['broad','21','149'],1800)])]:
            cpp=ROOT/(source+'.cpp')
            exe=Path(tmp)/source
            print('compiling',source,sha256(cpp.read_bytes()).hexdigest(),flush=True)
            subprocess.run(['clang++','-std=c++17','-O3','-Wall','-fsanitize=undefined','-fno-sanitize-recover=undefined',cpp,'-o',exe],check=True,timeout=80)
            for f,args,tm in batches:
                out=subprocess.run([exe,*args],capture_output=True,check=True,timeout=tm)
                if out.stdout!=(ROOT/f).read_bytes():
                    raise ValueError('replay mismatch '+f)
                print(out.stdout.decode().splitlines()[-1],flush=True)
                print('exact replay',f,sha256(out.stdout).hexdigest(),flush=True)
    print('PASS',flush=True)
if __name__=='__main__':replay()
