"""Replay mixed c derivative signs using a prior manifest of parameter weights."""
import argparse, datetime, hashlib, re, subprocess, time
from pathlib import Path
parser=argparse.ArgumentParser()
parser.add_argument('--dir',default='../review/cusp/weights')
parser.add_argument('--start',type=int,default=0)
parser.add_argument('--stop',type=int)
parser.add_argument('--wait',type=int,default=0)
parser.add_argument('--exe',default='./hs_faster')
parser.add_argument('--bins',type=int,default=64)
args=parser.parse_args()
deadline=time.monotonic()+args.wait
p=Path(args.dir)
def enforce(x):
    if not x:raise ValueError("manifest or verification failure")
def weight(p):
    while not p.exists() and time.monotonic()<deadline:time.sleep(2)
    return p.read_bytes()
total=[0,0,0,0,0]
rows=(p/'manifest.txt').read_text().splitlines()
last=1305686728000
for i,row in enumerate(rows):
    no,l,h,c=row.split()
    l,h,c=map(int,(l,h,c))
    enforce(no==str(i).zfill(3) and l==last and l<h and (c<l or c>h))
    last=h
    if i<args.start or args.stop is not None and i>=args.stop:continue
    hd=weight(p/(no+'.hdr'));table=p/(no+'.dat')
    a,b,x,y=map(int,hd.split())
    enforce((a,b)==(l,h) and 0<=x<=y)
    digest=hashlib.sha256(hd+weight(table)).hexdigest()
    res=subprocess.run([args.exe,str(table),str(a),str(b),str(args.bins)],text=True,capture_output=True,timeout=60)
    if res.returncode:
        print('fail',i,res.stderr,flush=True)
        raise ValueError("unresolved")
    B,S,P,T,D=map(int,re.search('boxes (\\d+) skipped (\\d+) proved (\\d+) trig (\\d+) depth (\\d+)',res.stdout).groups())
    enforce(B==2*(S+P)-1 and P>0)
    total=[total[0]+B,total[1]+S,total[2]+P,total[3]+T,max(total[4],D)]
    print(no,a,b,B,S,P,T,D,digest,flush=True)
if not args.stop:enforce(last==2000000000000)
print("summary",args.start,args.stop,*total,flush=True)
