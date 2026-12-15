"""Full independent endcap reproduction with bounded runtime."""
import subprocess
import sys
from pathlib import Path

p=Path(__file__).resolve().parent
with (p/'endcap_again.log').open('w') as f:
    subprocess.run([sys.executable,'-B',p/'endcap_again.py'],stdout=f,check=True,timeout=250)
print('PASS complete')
