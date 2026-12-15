"""Independent inventory/checkpoint audit for atlas/fast.cpp and atlas/w11.py."""
from pathlib import Path
from argparse import ArgumentParser
import ast
from ten import expect,require

A=Path(__file__).resolve().parents[1]/"atlas"

def fast(m,count):
    rows=(A/f"fast{m}.log").read_text().splitlines()
    previous=[0]*9
    done=False
    require(rows,"no data")
    for j,row in enumerate(rows,1):
        h=row.split()
        require(not done and len(h)==17 and h[0] in ("progress","done"),row)
        done=h[0]=="done"
        expected=count if done else 1000*j
        require(expected<=count and [int(v) for v in h[1:8]]==[m,max(m,11),12,0,expected,expected,0],"T interval or unresolved")
        split,*leaves=map(int,h[8:14])
        require(expected+split==sum(leaves),"leaf coverage")
        a=[split,*leaves,int(h[14]),int(h[15]),float(h[16])]
        require(all(x>=y for x,y in zip(a,previous)),"counter order")
        previous=a
        require(a[-2]<=40 and a[-3]<=2000000,"depth or tree")
    print("PASS" if done else "PARTIAL","T",m,"root graphs",expected,"of",count,"leaf boxes",expected+split,"depth",a[-2],flush=True)
    return done,expected+split

def angle(count):
    rows=(A/"w11.log").read_text().splitlines()
    done=False
    for j,row in enumerate(rows,1):
        require(not done,"extra W data")
        if j<=count//10000:require(row==f"progress {j*10000}","gap W")
        else:
            require(row.startswith("angle 11 to 12 {") and "} depth " in row,"W done")
            d=ast.literal_eval(row[row.index("{"):row.index("}")+1])
            require(d["core"]==count and d["core"]+d["split"]==d["passed"],"W coverage")
            print("PASS W 11",d,flush=True)
            done=True
    if not done: print("PARTIAL W 11",rows[-1:] or "no data",flush=True)
    return done

def main():
    p=ArgumentParser()
    p.add_argument("limit",type=int,choices=(11,12),nargs="?",default=12)
    limit=p.parse_args().limit
    sizes,counts=expect(12)
    print("rooted",sizes[11:],"primitive",counts[11:])
    status=[fast(m,counts[m]) for m in range(5,limit+1)]
    w=(limit==11 or angle(counts[11]))
    if not (w and all(ok for ok,_ in status)): raise SystemExit("PENDING")
    print("PASS all logs for",limit,"T graphs",sum(counts[5:limit+1]),"leaf boxes",sum(n for _,n in status))
if __name__=="__main__":main()
