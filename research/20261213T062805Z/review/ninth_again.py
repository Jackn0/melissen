"""Rerun the original checker and a hand-derivative checker with integer checks."""
from fractions import Fraction as F
from pathlib import Path
import subprocess
import tempfile

base=Path(__file__).resolve().parents[1]
def check():
    assert F(235,864)==(1+F(1,8)-F(3,81))/4
    for x,y in [(1,F(516,1000)),(F(825,1000),F(256,1000))]:
        assert (1-y)**2<F(100,81)-x*x
    assert (F(825,1000)-F(2,3))**2+(F(256,1000)-F(1,9))**2<F(4,81)
    assert F(175,1000)**2+((F(516,1000)-F(1,9))/3)**2<F(4,81)
    print("PASS exact side lengths and cap bounds",flush=True)
    with tempfile.TemporaryDirectory() as tmp:
        for source in ["edge/ninth.cpp","review/ninth_again.cpp"]:
            exe=Path(tmp)/"ninth"
            print("compiling",source,flush=True)
            subprocess.run(["c++","-std=c++17","-O3","-Wall","-Wextra","-fsanitize=undefined",
                            "-fno-sanitize-recover=undefined",base/source,"-o",exe],timeout=45,check=True)
            subprocess.run([exe],timeout=180,check=True)
    print("PASS",flush=True)

if __name__=="__main__":check()
