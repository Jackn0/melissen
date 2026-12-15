"""Repeat the Gaussian certificates with shifted subdivisions, in temporary files."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
top=Path(__file__).resolve().parents[1]
src=(top/'review/lattice/proof.cpp').read_text().replace('../../edge/dyadic.hpp',str(top/'edge/dyadic.hpp'))
src=src.replace('(B[j].a+B[j].b)/2','(9*B[j].a+7*B[j].b)/16')
src=src.replace('j<32;j++','j<39;j++').replace('rat(j,32),rat(j+1,32)','rat(j,39),rat(j+1,39)')
with TemporaryDirectory() as d:
    p=Path(d)
    (p/'replay.cpp').write_text(src)
    subprocess.run(['clang++','-std=c++17','-O3','-Wall','-ftrapv','replay.cpp','-o','replay'],cwd=p,check=True)
    subprocess.run(['./replay'],cwd=p,check=True)
