"""Compile with UB checks and rerun both octahedron integer certificates."""
from pathlib import Path
from hashlib import sha256
import tempfile
import subprocess

R=Path(__file__).resolve().parents[1]
def check():
    with tempfile.TemporaryDirectory() as tmp:
        for name,ref,arg in [('octa_finite','finite_check.log',[]),('octa_project','project_checked.log',['all'])]:
            source=R/'search'/(name+'.cpp')
            exe=Path(tmp)/'test'
            print("verifying",name,sha256(source.read_bytes()).hexdigest(),flush=True)
            subprocess.run(['c++','-std=c++17','-O3','-fsanitize=undefined',
                   '-fno-sanitize-recover=undefined',source,'-o',exe],check=True,timeout=60)
            out=subprocess.run([exe]+arg,check=True,capture_output=True,timeout=900)
            expected=(R/'search'/ref).read_bytes()
            print(out.stdout.decode().splitlines()[-1],flush=True)
            if out.stdout!=expected:
                raise ValueError("saved log mismatch")
            print('exact replay',ref,sha256(out.stdout).hexdigest(),flush=True)
    print("PASS",flush=True)

if __name__=="__main__":check()
