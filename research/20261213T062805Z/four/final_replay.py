"""Re-run selected short exact certificates, then audit packed graph inputs.

Use Python 3.9 or newer, running without -O.  Read-only apart from compiler
outputs in the automatically removed temporary directory.  No remote access.
"""
import gzip
from hashlib import sha256
from pathlib import Path
import subprocess
import sys
import tempfile
import time

root = Path(__file__).resolve().parent
deadline = time.monotonic() + 360


def run(cmd):
    timeout = min(120, deadline - time.monotonic())
    if timeout <= 0:
        raise TimeoutError
    return subprocess.run(cmd, check=True, capture_output=True, cwd=root, timeout=timeout).stdout


def compare(data, reference):
    old = (root / reference).read_bytes()
    if old != data:
        print('OUTPUT DIFFERS', reference, flush=True)
        print(data.decode(), flush=True)
        raise ValueError('See differing output above')
    print('MATCH', reference, sha256(data).hexdigest()[:16], flush=True)


def replay():
    tests = [(p.name, p.with_suffix('.txt').name) for p in sorted(root.glob('verify_*.py'))]
    tests += [(n + '.py', n + '.log') for n in ('flowdefect','profile_gap','convex_gap','cut_scale','ring_check')]
    tests += [(n + '_verify.py', n + '.log') for n in ('wedge_edge','flat_edge','wedge_quarter')]
    tests += [(n + '_verify.py', n + '_projection.log' if n != 'projection' else 'projection.log')
              for n in ('projection','slope','triangle')]
    for script,reference in tests:
        inputs = []
        if script.startswith(('projection_', 'slope_', 'triangle_')):
            inputs = [p.name for p in sorted(root.glob(script.split('_')[0] + '_*.txt'))]
        compare(run([sys.executable, '-B', script, *inputs]), reference)
    with tempfile.TemporaryDirectory(dir=root) as td:
        binary = str(Path(td)/'decorations')
        run(['clang++','-std=c++17','-O2','-fsanitize=undefined','-fno-sanitize-recover=all','decorations.cpp','-o',binary])
        for n in (8,12,20):
            compare(run([binary,str(n)]), 'decorations%d.txt' % n)
    for p in sorted(root.glob('*.gz')):
        count, lines = 0, 0
        h = sha256()
        with gzip.open(p,'rb') as source:
            while True:
                if time.monotonic() > deadline:
                    raise TimeoutError
                data = source.read(2**20)
                if not data:
                    break
                count += len(data)
                lines += data.count(b'\n')
                h.update(data)
        if not count:
            raise ValueError(p.name)
        print('GZIP OK',p.name,'bytes',count,'newlines',lines,'raw SHA256',h.hexdigest(),flush=True)
    print('FINAL_REPLAY_OK')


if __name__ == '__main__':
    replay()
