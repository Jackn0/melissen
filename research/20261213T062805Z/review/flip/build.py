"""Build a local Newton helper for exploratory scripts. Not used by trap.py."""
from pathlib import Path
import subprocess

here=Path(__file__).resolve().parent
source=(here.parents[1]/"atlas/guess.cpp").read_text()
source=source.replace(">30",">400").replace("t<70","t<350")
subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","-xc++","-","-o",str(here/"guess.so")],
               input=source.encode(),check=True,timeout=30)
