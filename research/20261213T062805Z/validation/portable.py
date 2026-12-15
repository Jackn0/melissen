"""Rebuild the portable Python archive and check it in isolated directories.

Run python3 -B validation/portable.py [--write] [python-executable ...].
No dependency outside the Python 3.9+ standard library.
"""
import argparse
import hashlib
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parents[1]
FILES = ("greedy.py", "algorithm/__init__.py", "algorithm/algebra.py",
         "algorithm/bounds.py", "algorithm/symbolic.py", "algorithm/verify.py",
         "validation/challenge.py")
TARGET = ROOT / "melissen.pyz"
ENTRY = b'''import sys
if sys.argv[1:2] == ["verify"]:
    del sys.argv[1]
    from algorithm.verify import main
elif sys.argv[1:2] == ["challenge"]:
    del sys.argv[1]
    from validation.challenge import main
else:
    if len(sys.argv)==1 or sys.argv[1] in ("--help","-h"):
        print("Melissen research. Global optimality for arbitrary N is open.")
        print("  python3 melissen.pyz --sides 3 4 5 -n 6 --certify --out example")
        print("  python3 melissen.pyz verify example/layout.json --compare example/certificate.json")
        print("  python3 melissen.pyz challenge example/layout.json --witness example/certificate.json")
        print("  python3 melissen.pyz challenge candidate.json")
        if len(sys.argv)==1:
            sys.argv.append("--help")
    from greedy import main
sys.exit(main())
'''


def build():
    data = io.BytesIO()
    with zipfile.ZipFile(data, mode="w") as z:
        for name, content in [("__main__.py",ENTRY), ("validation/__init__.py",b"")]+[
                (name,(ROOT/name).read_bytes()) for name in FILES]:
            info = zipfile.ZipInfo(name,(2026,12,13,6,28,4))
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            z.writestr(info,content)
    return data.getvalue()


def need(ok, label):
    if not ok:
        raise RuntimeError(label)


def check(py, blob):
    with tempfile.TemporaryDirectory(prefix="melissen-standalone-") as tmp:
        work = Path(tmp)
        app = work / "melissen.pyz"
        app.write_bytes(blob)

        def run(*args, code=0):
            proc = subprocess.run([py,"-I","-S","-B",str(app),*args],cwd=work,
                                  capture_output=True,timeout=40)
            need(proc.returncode==code, (args,proc.returncode,proc.stderr[-1500:]))
            return proc.stdout if code==0 else proc.stderr

        need(b"challenge" in run(),"no help")
        need(b"--sides" in run("--help"),"no usage")
        for tag in ("345","12","13","100","prefix"):
            base=ROOT/"algorithm"/("demo-"+tag)
            orig=json.loads((base/"layout.json").read_bytes())
            mode,values=next(iter(orig["input"].items()))
            output=work/tag
            run("--"+mode,*values,"-n",str(orig["n"]),"--out",output,"--certify")
            for name in ("layout.json","layout.svg","certificate.json"):
                need((output/name).read_bytes()==(base/name).read_bytes(),(tag,name))
            layout,cert=output/"layout.json", output/"certificate.json"
            proof=json.loads(run("verify",layout,"--compare",cert))
            need(proof==json.loads(cert.read_bytes()),"certificate")
            r=json.loads(run("challenge",layout,"--witness",cert))
            need(r["status"]=="no_strict_gain" and r["feasible"],r["status"])
            print("PASS",py,tag,mode,"n",orig["n"],"byte-for-byte, verify, challenge",flush=True)
        run("--sides","1","1","2","-n","3",code=2)
        run("--vertices","0","0","1","1","2","2","-n","2",code=2)
        run("--sides","1","1","1","-n","14","--out","edge")
        d=json.loads((work/"edge"/"layout.json").read_bytes())
        need(not d["optimality_proof"]["covers_requested_n"],"scope")
        need(not (work/"edge"/"certificate.json").exists(),"unexpected certificate")
        d["disks"][1]["x"]=d["disks"][0]["x"]
        d["disks"][1]["y"]=d["disks"][0]["y"]
        (work/"invalid.json").write_text(json.dumps(d),encoding="utf-8")
        run("verify","invalid.json",code=2)
        need(json.loads(run("challenge","invalid.json",code=2))["status"]=="rejected","overlap")
        print("PASS",py,"negative cases and uncertified N=14 scope",flush=True)


if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write",action="store_true",help="write melissen.pyz before testing")
    ap.add_argument("interpreters",nargs="*",default=[])
    args=ap.parse_args()
    blob=build()
    if args.write:
        TARGET.write_bytes(blob)
    need(TARGET.read_bytes()==blob,"archive differs from current sources")
    print("melissen.pyz",len(blob),"bytes, SHA256",hashlib.sha256(blob).hexdigest(),flush=True)
    for py in (args.interpreters or [sys.executable]):
        check(py,blob)
    print("PASS isolated execution with only the single archive.")
