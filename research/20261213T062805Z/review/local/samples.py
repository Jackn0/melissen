import subprocess,tempfile,sys
from pathlib import Path
with tempfile.TemporaryDirectory() as tmp:
    exe=Path(tmp)/'samples'
    subprocess.run(['c++','-std=c++17','-O3','samples.cpp','-o',exe],check=True,timeout=45)
    data=subprocess.run([sys.executable,'-B','coeff.py','3','4','5','6','7','8'],capture_output=True,check=True,timeout=45)
    subprocess.run([exe,*sys.argv[1:]],input=data.stdout,check=True,timeout=180)
