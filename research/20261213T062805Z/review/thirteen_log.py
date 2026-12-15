"""Checkpoint audit of N=13 T root sweeps and W12, requiring all expected graphs."""
from argparse import ArgumentParser
from pathlib import Path
import ast
from ten import expect,require

A=Path(__file__).resolve().parents[1]/"atlas"


def stage(m,start,stop):
    fn=f"n13_{m}.log" if m<13 else f"n13_{m}_{start}.log"
    if not (A/fn).is_file():
        print("MISSING",fn,flush=True)
        return False,0
    done=False
    previous=[0]*9
    cnt=0;split=0;depth=0
    for j,row in enumerate((A/fn).read_text().splitlines(),1):
        h=row.split()
        require(not done and len(h)==17 and h[0] in ("progress","done"),row)
        done=h[0]=="done"
        expected=stop if done else start+1000*j
        cnt=expected-start
        require(expected<=stop and [int(v) for v in h[1:8]]==[m,13,13,start,expected,cnt,0],"T range/unresolved")
        split,*leaves=map(int,h[8:14])
        require(cnt+split==sum(leaves),"leaf coverage")
        depth=int(h[15])
        a=[split,*leaves,int(h[14]),depth,float(h[16])]
        require(all(x>=y for x,y in zip(a,previous)),"counter order")
        previous=a
        require(depth<=40 and a[-3]<=2000000,"depth or tree")
    print("PASS" if done else "PARTIAL","T",m,"start",start,"graphs",cnt,"of",stop-start,"leaves",cnt+split,"depth",depth,flush=True)
    return done,cnt+split


def w12(size):
    rows=(A/"w12.log").read_text().splitlines()
    done=False
    previous=[0]*5
    for j,row in enumerate(rows,1):
        h=row.split()
        require(not done and h[0] in ("progress","done"),row)
        done=h[0]=="done"
        i=size if done else 10000*j
        require(i<=size and list(map(int,h[1:3]))==[0,i],"W range")
        d=ast.literal_eval(row[row.index("{"):row.index("}")+1])
        require(d["core"]==i and d["core"]+d.get("split",0)==d["radius"]+d.get("area",0),"W leaf cover")
        a=[i,d.get("split",0),d["radius"],d.get("area",0),float(h[-1])]
        require(all(x>=y for x,y in zip(a,previous)),"W checkpoint order")
        previous=a
    require(done,"W incomplete")
    print("PASS W 12",d,flush=True)


def main():
    p=ArgumentParser()
    p.add_argument("--only-w",action="store_true")
    w=p.parse_args().only_w
    sizes,counts=expect(13)
    w12(counts[12])
    if w:return
    print("rooted",sizes[13],"primitive",counts[13])
    status=[stage(m,0,counts[m]) for m in range(5,13)]
    status.extend([stage(13,0,2500000),stage(13,2500000,counts[13])])
    if not all(ok for ok,_ in status):raise SystemExit("PENDING")
    print("PASS all logs for 13 T graphs",sum(counts[5:]),"leaf boxes",sum(n for _,n in status))
if __name__=="__main__":main()
