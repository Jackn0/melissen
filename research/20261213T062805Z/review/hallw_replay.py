"""Compile the W one-fifth checker under undefined-behavior diagnostics."""
from pathlib import Path
import tempfile,subprocess
from hashlib import sha256
ROOT=Path(__file__).resolve().parents[1]/'hallw'
with tempfile.TemporaryDirectory() as path:
    target=Path(path)/'audit'
    src=ROOT/'verify.cpp'
    print('sha256',sha256(src.read_bytes()).hexdigest(),flush=True)
    subprocess.run(['clang++','-std=c++17','-O3','-fsanitize=undefined','-fno-sanitize-recover=undefined',src,'-o',target],timeout=60,check=True)
    run=subprocess.run([target,'12500'],timeout=600,check=True,capture_output=True)
    print(run.stdout.decode().splitlines()[-1],flush=True)
    print('output',sha256(run.stdout).hexdigest(),flush=True)
    if run.stdout!=(ROOT/'all.log').read_bytes():raise ValueError('mismatch')
    print('PASS exact match',flush=True)
