"""UBSan re-run of the regular-shape windows with an integer conversion sanitizer."""
from pathlib import Path
import subprocess,tempfile
d=Path(__file__).resolve().parent.parent/'slope'
with tempfile.TemporaryDirectory() as work:
    exe=Path(work)/"slope_repeat"
    subprocess.run(["clang++","-std=c++17","-Wall","-Wextra","-O2","-fsanitize=undefined,implicit-integer-truncation","-fno-sanitize-recover=all",str(d/"check.cpp"),"-o",exe],check=True,timeout=35)
    output=subprocess.run([exe,"1024","65","75"],check=True,timeout=260,stdout=subprocess.PIPE).stdout
    print(output.decode(),end="")
    assert output==(d/"first.log").read_bytes()
    print("PASS exact match")
