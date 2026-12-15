"""Reproduce selected independent checks in a temporary directory.
Requires a C++17 compiler. No files in atlas/ or four/ are changed.
"""
from pathlib import Path
import shutil
import sys
import tempfile
import subprocess
from time import monotonic

ROOT=Path(__file__).resolve().parents[1]
P=[sys.executable,"-B"]


def run(work,cmd,timeout=150):
    print("run",*[Path(c).name for c in cmd],flush=True)
    subprocess.run(cmd,cwd=work,timeout=timeout,check=True)


def main():
    with tempfile.TemporaryDirectory() as name:
        root=Path(name)
        wf=root/"four";wf.mkdir()
        wa=root/"atlas";wa.mkdir()
        for src,dest,files in [
          (ROOT/"four",wf,"decorations.cpp axis.cpp sector.py angle.py cores.py sector_guess.cpp"),
          (ROOT/"atlas",wa,"root.py expand.py verify.py graphs.py guess.cpp")]:
            for file in files.split():
                shutil.copyfile(src/file,dest/file)
        for n in range(3,11):
            for fn in [f"core{n}.jsonl.gz",f"axis{n}.gz"]+([f"angle{n}-12.gz"] if n<=6 else []):
                shutil.copyfile(ROOT/"four"/fn,wf/fn)
        flags=["c++","-std=c++17","-O3","-fno-sanitize-recover=all","-fsanitize=undefined"]
        for name in ("decorations","axis"):
            run(wf,flags+[name+".cpp","-o",name],30)
        for kind in ("M","P"):
            run(wf,["./decorations","10",kind],60)
        run(wf,P+["sector.py","replay",*map(str,range(3,11))])
        run(wf,["./axis","10",*[f"axis{i}.in" for i in range(3,11)]])
        run(wf,P+["angle.py","replay","12","3","4","5","6"])
        run(wa,["c++","-std=c++17","-O3","-shared","-fPIC","guess.cpp","-o","guess.so"],30)
        for n,b,e in ((5,0,1),(9,1700,1703),(10,22999,23002)):
            run(wa,P+["root.py",str(wa/"guess.so"),str(n),"5","10","--start",str(b),"--end",str(e)],90)
    print("PASS T example and small cores, W replay m=3..6, L complete rerun through 10",flush=True)


if __name__=="__main__":main()
