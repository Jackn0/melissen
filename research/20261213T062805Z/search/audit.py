"""Single-process checks and optional certificate replay. Run in search/ with Python 3.9+."""
import argparse
import ast
import csv
import hashlib
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

def check(condition, *context):
    if not condition:
        raise ValueError(context)

def read(path):
    return Path(path).read_text(encoding="utf8")

def run(*args):
    return subprocess.run(args, encoding="utf8", stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                          check=True, timeout=600).stdout

def source_checks(build):
    py, cpp, md = (sorted(Path(".").glob(f"*.{ext}")) for ext in ("py", "cpp", "md"))
    for p in py:
        ast.parse(read(p), filename=str(p))
    links = 0
    for p in md:
        for link in re.findall(r"\]\(([^()]+)\)", read(p)):
            if "://" not in link:
                check(Path(link.split("#")[0]).exists(), "missing", p, link)
                links += 1
    if build:
        for p in cpp:
            run(os.environ.get("CXX", "clang++"), "-std=c++17", "-fsyntax-only", "-ftrapv", str(p))
    print("Source checks", len(py), "Python", len(cpp) if build else 0,
          "C++", len(md), "Markdown", links, "local links", flush=True)

def scans():
    for name, cases, steps in (("forces",8207,7671200),("octa",24566,43584800),("core_scan.fixed",1811,1931864064)):
        with open(name+".csv") as f:
            rows = list(csv.DictReader(f))
        check(len(rows)==cases and sum(int(x["n"])*int(x.get("n_cores",1)) for x in rows)==steps, name)
        if name == "forces":
            check(all(float(x["min_rel"])>0 for x in rows), name)
        elif name == "octa":
            check(all(float(x["max_gain_fraction"])<0 for x in rows), name)
        else:
            check(all(int(x["n_cores"])==1482 and int(x["fail"])==int(x["positive_cases"])==0
                      and float(x["max_gain_relative"])<0 for x in rows), name)
        print("Numerical search only", name, cases, steps, flush=True)

def logs(*names):
    return [line for p in names for line in read(p+".log").splitlines()]

def core_logs():
    target = {3:1,4:3,5:12,6:52,7:241,8:1173,9:5929,10:30880}
    for k in (6,8):
        found = {}
        for line in logs(f"tc{k}_fast",f"tc{k}_fast10"):
            if not line.startswith("PASS "):
                continue
            w=line.split()
            m,n=int(w[1][2:]),int(w[2][2:])
            check(m not in found and n+int(w[3])==sum(map(int,w[4:-2])), line)
            found[m]=n
        check(found=={m:n for m,n in target.items() if m>=4}, found)
        found={}
        for line in logs(*( ("wc6","wc6_10") if k==6 else ("wc8",) )):
            if not line.startswith("PASS "):
                continue
            m=int(line.split()[1])
            obj=ast.literal_eval(line[line.index("{"):line.index("}")+1])
            check(m not in found and obj["maps"]+obj["split"]==sum(obj.get(key,0) for key in
                  ("small","gap0","gap2","gap8")), line)
            found[m]=obj["maps"]
        check(found==target,found)
        print("T/W log counts", k, sum(target.values())-1, sum(target.values()), flush=True)
    arc=logs("arc_convex128")
    check(len(arc)==8 and {int(l.split()[2][2:]):int(l.split()[3][7:]) for l in arc if
          l.startswith("OK K=128 ")}==target,arc)
    def load(name):
        return [l.split()[:8] for l in logs(name) if l.startswith("OK ")]
    rows=load("l128")
    check(rows==load("l128_ubsan")==load("../review/l128_replay"), "L128 log mismatch")
    check(len(rows)==48 and {(int(w[1]),int(w[2])) for w in rows}==
          {(i,j) for i in range(8) for j in range(6)}, "basis")
    check(all(int(w[3])+1==sum(map(int,w[4:7])) for w in rows), "leaves")
    check(sum(int(w[3]) for w in rows)==7419175, "splits")
    mix=logs("strip_mix")
    check(len(mix)==104 and all(l.startswith("OK ") and int(l.split()[7])+1==
          sum(int(l.split()[j]) for j in (9,11,13)) for l in mix),"strip mix")
    check(read("tsign.log")==read("tsign_usb.log") and logs("tsign")[-1].startswith("PASS ")
          and logs("tsmall")[-1].startswith("PASS "),"T pressure")
    check(all(logs(f"cross_low{i}{j}")[-1]=="PASS" for i in range(1,5) for j in range(2))
          and logs("cross_small")[-1].startswith("PASS "), "cross")
    print("Logs consistent, L128 48 cases 7419223 leaves, strip 104 cases, pressure and crossing PASS",flush=True)

def check_table(dirname,old_logs,review,expected,lo,hi,num):
    p=Path("../review/cusp")/dirname
    rows=[l for l in logs(*old_logs) if not l.startswith("summary ")]
    table=read(p/"manifest.txt").splitlines()
    reviewed=[l.split()[:2] for l in logs(review) if re.match(r"^\d{3} ",l)]
    check(len(rows)==len(table)==len(reviewed)==num,dirname)
    total=[0]*5
    for i,(record,entry,indep) in enumerate(zip(rows,table,reviewed)):
        no,l,h,c=entry.split()
        l,h,c=int(l),int(h),int(c)
        check(no==f"{i:03d}" and lo==l<h and (c<l or c>h),entry)
        lo=h
        head=(p/(no+".hdr")).read_bytes()
        a,b,x,y=map(int,head.split())
        check((a,b)==(l,h) and 0<=x<=y,head)
        digest=hashlib.sha256(head+(p/(no+".dat")).read_bytes()).hexdigest()
        fields=record.split()
        check(len(fields)==9 and fields[:3]==[no,str(l),str(h)] and fields[8]==digest
              and indep==[no,digest],no)
        vals=list(map(int,fields[3:8]))
        B,S,P,T,D=vals
        check(B==2*(S+P)-1 and S==0 and P>0, record)
        total=[a+b for a,b in zip(total[:4],vals[:4])]+[max(total[4],D)]
    check(lo==hi and total==expected,lo,total)
    print("Weight hashes and tree counts",dirname,num,total,flush=True)
    return rows

def derivatives(replay):
    for basename in ("hp_bounds","hs_bounds","hs_ext_bounds"):
        check(run(sys.executable,"-B",basename+".py")==read(basename+".log"),basename)
    weights=check_table("weights",("hs_first","hs_latter"),"hs_review",
              [153836,0,77047,2160235,14],1305686728000,2000000000000,258)
    ext=check_table("extended",("hs_extended",),"hs_ext_review",
              [105216,0,52658,1526814,14],2000000000000,2200000000000,100)
    if not replay:
        return
    with tempfile.TemporaryDirectory(prefix="audit-",dir=".") as temp:
        for prog,runner,lines in (("hp_verify",None,logs("hp_proof")),("hs_faster","hs_all.py",weights),
                                  ("hs_ext","hs_extended.py",ext)):
            exe=str(Path(temp).resolve()/prog)
            run(os.environ.get("CXX","clang++"),"-std=c++17","-O3","-ftrapv","-fsanitize=undefined",
                "-fno-sanitize-recover=all",prog+".cpp","-o",exe)
            if runner:
                actual=run(sys.executable,"-B",runner,"--exe",exe).splitlines()
                check(actual[-1].startswith("summary ") and actual[:-1]==lines,prog)
            else:
                check(run(exe,"../review/cusp/mass.dat","128").splitlines()==lines,prog)
            print("UBSan replay matched",prog,flush=True)

def support():
    cases=[("verify_endpoints", None), ("verify_wedge","wedge_verify.txt"),
           ("diff_verify","diff_verify9.log"), ("dg_verify","dg_integral.log"),
           ("dg_verify","dg_163_integral.log","dg_5337_48_4.dat"),
           ("dc_verify","dc_283_integral.log"), ("cd_verify","cd_30_integral.log"),
           ("cross_small","cross_small.log"), ("root_audit","root_audit.log")]
    for f, log, *args in cases:
        text=run(sys.executable,"-B",f+".py",*args)
        if log:
            check(text==read(log),f)
        else:
            check(text.splitlines()==["h = 0 upper = 742729139/750000000",
                  "h = 1/3 upper = 29418205240005297/29859569000881000"],f)
        print("Replayed",f,*args,flush=True)
    with tempfile.TemporaryDirectory(prefix="audit-",dir=".") as temp:
        raw=subprocess.run([sys.executable,"-B",str(Path("arc_pre.py").resolve()),*map(str,range(3,11))],
             cwd=temp,timeout=180,check=True,stdout=subprocess.PIPE,text=True).stdout
        for n,count in enumerate((1,3,12,52,241,1173,5929,30880),3):
            check(raw.splitlines()[n-3]==f"strip {n} {count}","axis",n)
            with (Path(temp)/f"axis{n}.in").open() as f:
                check(f.readline().split()==[str(n),str(count)] and sum(1 for row in f)==(n+1)*count, n)
        print("Validated all three-axis input witnesses",flush=True)
        for prog in ("tsign","tsmall","cd_rings"):
            exe=str(Path(temp).resolve()/prog)
            run(os.environ.get("CXX","clang++"),"-std=c++17","-O3","-ftrapv","-fsanitize=undefined",
                "-fno-sanitize-recover=all",prog+".cpp","-o",exe)
            check(run(exe)==read(prog+".log"),prog)
            print("UBSan replay matched",prog,flush=True)

def main():
    os.chdir(Path(__file__).resolve().parent)
    p=argparse.ArgumentParser()
    p.add_argument("--check-build",action="store_true",help="syntax check all C++ sources")
    p.add_argument("--derivatives",action="store_true",help="recompile and rerun d and 358 sign certificates")
    p.add_argument("--support",action="store_true",help="replay map checks, axis witnesses, pressure and scalar bounds")
    args=p.parse_args()
    os.environ.pop("PYTHONOPTIMIZE",None)
    source_checks(args.check_build)
    scans()
    core_logs()
    if args.support:
        support()
    derivatives(args.derivatives)
    print("Requested audit checks passed")

if __name__=="__main__":
    main()
