"""Replay L, W and T interval certificates with finer rounding and Clang sanitizers."""
from pathlib import Path
import tempfile, subprocess, sys, hashlib
base=Path(__file__).resolve().parent.parent
files=list((base/"review"/"pressure").glob("*.cpp"))+list((base/"search").glob("ts*.cpp"))+[base/"edge"/"dyadic.hpp"]
def cert(source,prec=39,extra=()):
    with tempfile.TemporaryDirectory() as d:
        wd=Path(d)
        for file in files:
            dst=wd/file.relative_to(base)
            dst.parent.mkdir(parents=True,exist_ok=True)
            s=file.read_text()
            if file.name=="dyadic.hpp":
                assert "int B=36" in s
                s=s.replace("int B=36",f"int B={prec}")
            dst.write_text(s)
        src=wd/source
        digest=hashlib.sha256(src.read_bytes()).hexdigest()
        exe=wd/'checker'
        cxx=['clang++','-std=c++17','-O2','-Wall','-fsanitize=undefined','-fno-sanitize-recover=all','-o',exe,src]
        subprocess.run(cxx,check=True,timeout=30)
        result=subprocess.run([exe,*extra],capture_output=True,text=True,timeout=160)
        print(source,*extra,'bits',prec,digest)
        print(*result.stdout.strip().splitlines()[-2:],sep='\n',flush=True)
        if result.returncode:print(result.stderr)
        result.check_returncode()
        assert "PASS" in result.stdout
if __name__=='__main__':
    selected=sys.argv[1:] or ["finite","small","wdisk","wsmall","wwall","wwall_small","tsign","tsmall"]
    for name in selected:
        parent="search/" if name.startswith("ts") else "review/pressure/"
        cert(parent+name+".cpp",39,["5"] if name in ("finite","wdisk") else [])
