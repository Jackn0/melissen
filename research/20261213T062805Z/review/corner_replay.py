"""Run the complete corner certificates twice with sanitizer and altered subdivision."""
from pathlib import Path
import tempfile,sys,subprocess,re
base=Path(__file__).resolve().parent
src=(base/'wheel/corner.cpp').read_text()
hdr=(base.parent/'edge/dyadic.hpp').read_text()
def strip(line):
    return line.split(" seconds=")[0]
def check(lines,mode,num):
    assert len(lines)==num
    for i,line in enumerate(lines):
        a,b,c,d,e,f,g,h,j=map(int,re.findall(r'\d+',strip(line)))
        assert (a,b)==(mode,i) and c==2*(d+e+f+g+h)-i-1
    print('strips',num,lines[-1],flush=True)
with tempfile.TemporaryDirectory() as d:
    path=Path(d)
    for bits,num in ((36,64),(38,80)):
        (path/'dyadic.hpp').write_text(hdr.replace('int B=36;',f'int B={bits};'))
        s=src.replace('../../edge/dyadic.hpp','dyadic.hpp')
        if num!=64:
            s=s.replace(':64;',f':{num};').replace('m>64','m>80').replace('i+32,96','i+40,120').replace('i+33,96','i+41,120')
        (path/'retry.cpp').write_text(s)
        for mode in (0,1):
            flags=['clang++','-std=c++17','-Wall','-Wextra','-O3','-fsanitize=undefined,implicit-integer-truncation','-fno-sanitize-recover=all',f'-DDUAL={mode}']
            subprocess.run([*flags,path/'retry.cpp','-o',path/'retry'],check=True,timeout=50)
            lines=subprocess.run([path/'retry'],check=True,timeout=280,text=True,stdout=subprocess.PIPE).stdout.splitlines()
            if num==64:
                ref=(base/f'wheel/corner{mode}.log').read_text().splitlines()
                assert list(map(strip,lines))==list(map(strip,ref))
            check(lines,mode,num)
print("PASS")
