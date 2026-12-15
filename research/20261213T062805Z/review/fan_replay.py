"""Replay full FAN with an alternative radius-squared grid and all 24 prefixes."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess,signal
signal.alarm(480)
D=Path(__file__).resolve().parent.parent
with TemporaryDirectory() as d:
    p=Path(d)
    h=(D/'edge/dyadic.hpp').read_text()
    assert h.count('constexpr int B=36;')==1
    (p/'dyadic.hpp').write_text(h.replace('constexpr int B=36;','constexpr int B=39;'))
    c=(D/'flips/fan.cpp').read_text().replace('../edge/dyadic.hpp','dyadic.hpp')
    i=c.index('    W sum=0;')
    j=c.index('    return true;',i)
    c=c[:i]+'''    W lower[24], upper[24];
    for(int k=0;k<24;k++) {
        if(A[k/2]<=0 || B[k]<=0)std::abort();
        lower[k]=W(S)*S*S/(W(A[k/2])*A[k/2]);
        upper[k]=(W(S)*S*S+W(B[k])*B[k]-1)/(W(B[k])*B[k]);
    }
    sort(lower,lower+24);
    sort(upper,upper+24);
    W left=0,right=0;
    for(int k=0;k<24;k++) {
        left+=lower[k];right+=upper[k];
        if(left<right)return false;
    }
''' + c[j:]
    (p/'fan.cpp').write_text(c)
    subprocess.run(['c++','-std=c++20','-O3','-Wall','-Wextra','-fsanitize=undefined',
                    '-fno-sanitize-recover=undefined','fan.cpp','-o','fan'],cwd=d,check=True,timeout=45)
    subprocess.run([str(p/'fan'),'32'],cwd=d,check=True,timeout=410)
