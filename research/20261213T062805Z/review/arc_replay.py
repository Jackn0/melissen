"""Recheck all axes and rerun arc and strip certificates with sanitizers."""
from pathlib import Path
import tempfile,sys,subprocess,hashlib
d=Path(__file__).resolve().parent.parent/'search'
cases={'arc_small':('arc_small28.log','28'),'arc_convex':('arc_convex128.log','128'),'arc_large':('arc_large.log',None),'strip_mix':('strip_mix.log',None)}
sel=sys.argv[1:] or list(cases)
with tempfile.TemporaryDirectory() as w:
    axes=[]
    if any(cases[name][1] for name in sel):
        m=list(map(str,range(3,11)))
        subprocess.run([sys.executable,'-B',d/'arc_pre.py',*m],cwd=w,check=True,timeout=180)
        for i in m:
            f=Path(w)/f'axis{i}.in'
            if (d/f.name).is_file():assert f.read_bytes()==(d/f.name).read_bytes()
            print(f.name,hashlib.sha256(f.read_bytes()).hexdigest(),flush=True)
            axes.append(f)
    for name in sel:
        log,K=cases[name]
        exe=Path(w)/name
        flags=['clang++','-std=c++17','-Wall','-Wextra','-O3','-fsanitize=undefined,implicit-integer-truncation','-fno-sanitize-recover=all']
        subprocess.run([*flags,d/f'{name}.cpp','-o',exe],check=True,timeout=50)
        out=subprocess.run([exe,*([K,*axes] if K else [])],check=True,timeout=400,stdout=subprocess.PIPE).stdout
        assert out==(d/log).read_bytes()
        print(name,len(out.splitlines()),"rows, byte-for-byte match",hashlib.sha256(out).hexdigest(),flush=True)
print("PASS")
