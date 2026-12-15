"""Offline audit, including a stand-alone exact check of the public examples.
Uses only Python 3.9+ standard library for the default mode. No source files modified.
"""
import argparse
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]

def require(ok, msg):
    if not ok:
        raise ValueError(msg)

def execute(*args, quiet=False):
    return subprocess.run([sys.executable, "-B", *map(str, args)], cwd=ROOT, check=True,
                          stdout=subprocess.PIPE if quiet else None, timeout=360)

def sqrt_test(a, q, b):
    """Decide a sqrt(q) >= b exactly."""
    if a < 0:
        return b <= 0 and a*a*q <= b*b
    return b <= 0 or a*a*q >= b*b

def pi_interval():
    def atan_inv(t):
        terms = [F((-1)**i, (2*i+1)*t**(2*i+1)) for i in range(46)]
        return sum(terms), sum(terms[:-1])
    a,b = atan_inv(5)
    c,d = atan_inv(239)
    return 16*a-4*d, 16*b-4*c

def check_witness(layout, cert):
    data = layout['input']
    n = layout['n']
    scale = F(cert["rational_radius_factor"])
    require(0 < scale < 1 and cert["n"] == n > 0, "witness scale or number")
    require(len(layout["disks"]) == n, "disk count")
    canonical = json.dumps(layout, sort_keys=True, separators=(",", ":")).encode()
    require(cert["layout_sha256_canonical_json"] == hashlib.sha256(canonical).hexdigest(), "JSON hash")
    if "sides" in data:
        a,b,c = map(F, data["sides"])
        require(a>0 and b>0 and c>0 and abs(a-b)<c<a+b, "sides")
        u = (b*b+c*c-a*a)/(2*c)
        q = b*b-u*u
        require(q>0, "height")
        def inside(x,y,r):
            return y>=r and sqrt_test(c-x,q,a*r-(u-c)*y) and sqrt_test(x,q,b*r+u*y)
    else:
        nums = list(map(F, data["vertices"]))
        vertices = list(zip(nums[::2], nums[1::2]))
        require(len(nums)==6, "vertices")
        def det(A,B,X):
            return (B[0]-A[0])*(X[1]-A[1])-(B[1]-A[1])*(X[0]-A[0])
        area2 = det(*vertices)
        require(area2!=0, "collinear")
        def inside(x,y,r):
            for A,B in zip(vertices, vertices[1:]+vertices[:1]):
                z = det(A,B,(x,y))
                if z*area2<=0 or z*z < ((B[0]-A[0])**2+(B[1]-A[1])**2)*r*r:
                    return False
            return True
    disks = []
    for j,row in enumerate(layout["disks"]):
        x,y,r = F(row["x"]),F(row["y"]),scale*F(row["r"])
        require(r>0 and inside(x,y,r), ("wall", j))
        for i,(u0,v0,w0) in enumerate(disks):
            require((x-u0)**2+(y-v0)**2 >= (r+w0)**2, ("overlap", i,j))
        disks.append((x,y,r))
    total = sum(r*r for _,_,r in disks)
    a0,b0 = pi_interval()
    lo,hi = map(F,cert["witness_area"])
    require(0 < lo <= a0*total <= b0*total <= hi, "witness area")
    return n

def examples():
    for tag,n,covered in [('345',6,True), ('12',12,True), ('13',13,True), ('100',100,False), ('prefix',348,True)]:
        base = ROOT/"algorithm"/("demo-"+tag)
        raw = base/"layout.json"
        cf = base/"certificate.json"
        layout = json.loads(raw.read_text(encoding="utf-8"))
        cert = json.loads(cf.read_text(encoding="utf-8"))
        require(n==check_witness(layout,cert),"example count")
        require(cert["ideal_greedy_optimal_within_proved_scope"] is covered, "scope")
        require(cert["rational_witness_claimed_optimal"] is False, "rounded witness status")
        execute("algorithm/verify.py",raw,"--compare",cf,quiet=True)
        print("PASS demo-"+tag,"n",n,"pairs",n*(n-1)//2,"walls",3*n,"ideal covered",covered,flush=True)

def integrity():
    path = ROOT/"validation"/"SHA256SUMS"
    if not path.exists():
        raise FileNotFoundError(path)
    count = 0
    for line in path.read_text(encoding="utf-8").splitlines():
        expected,rel = line.split("  ",1)
        target = (ROOT/rel).resolve()
        require(ROOT in target.parents and target.is_file(), rel)
        require(hashlib.sha256(target.read_bytes()).hexdigest()==expected,rel)
        count+=1
    require(count>0,"empty manifest")
    print("PASS file hashes",count,flush=True)

if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sha256",action="store_true",help="check the archived run's file hashes")
    parser.add_argument("--chamber",action="store_true",help="recompile and run the critical dimension interval checks (C++17)")
    opts = parser.parse_args()
    if opts.sha256:
        integrity()
    execute("-m","unittest","-v","test_greedy")
    examples()
    execute("review/thirteen_log.py")
    if opts.chamber:
        execute("chamber/replay.py")
    print("PASS checks requested. This does not repeat the complete enumeration or prove the conjecture.")
