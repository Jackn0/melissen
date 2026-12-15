from pathlib import Path
import tempfile,sys,subprocess
p=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as d:
    exe=Path(d)/'test'
    subprocess.run(['clang++','-std=c++17','-O3','-Wall','-fsanitize=undefined','-fno-sanitize-recover=undefined',p/(sys.argv[1]+'.cpp'),'-o',exe],check=True,timeout=60)
    subprocess.run([exe,*sys.argv[2:]],check=True,timeout=360)
