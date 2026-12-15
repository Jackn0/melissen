"""Compare the *completed* final rerun slices against signed integer counts in
the original n=13 campaign. Independent of rerun.py. Unfinished work is ignored.
The counts check coverage and agreement. Only running the verifier checks all boxes.
"""
import argparse
from pathlib import Path
from collections import defaultdict

ROOT=Path(__file__).resolve().parents[1]
SIZES={5:12,6:52,7:241,8:1173,9:5929,10:30880,11:164796,12:897380,13:4970296}

def require(ok,desc):
    if not ok:raise ValueError(desc)

def checkpoints():
    for m,n in SIZES.items():
        intervals = [(0,n)] if m!=13 else [(0,2500000),(2500000,n)]
        for a,b in intervals:
            source="n13_%d.log"%m if m!=13 else "n13_%d_%d.log"%(m,a)
            totals=(0,)*6
            yield (m,a,a),totals
            last=a
            for row in (ROOT/"atlas"/source).read_text().splitlines():
                v=row.split()
                k=int(v[5]);c=tuple(map(int,v[8:14]))
                require(last<=k<=b and int(v[6])==k-a and int(v[7])==0,row)
                require(all(x<=y for x,y in zip(totals,c)),row)
                require(k-a+c[0]==sum(c[1:]),row)
                if last==k:require(c==totals,row)
                totals=c;last=k
                yield (m,a,k),c
            require(v[0]=='done' and last==b,source)

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("logs",nargs='*',type=Path)
    ap.add_argument("--require-all",action="store_true")
    ap.add_argument("--list-gaps",action="store_true")
    args=ap.parse_args()
    logs=args.logs or [ROOT/"validation"/n for n in ("rerun.log","reverse.log")]
    if not args.logs and (ROOT/"validation"/"finish.log").is_file():
        logs.append(ROOT/"validation"/"finish.log")
    counts=dict(checkpoints())
    covered=defaultdict(set)
    duplicates=0
    for fn in logs:
        for row in fn.read_text().splitlines():
            v=row.split()
            require(len(v)>=2 and v[1]!='ERROR',row)
            if v[1]!='ok':continue
            m,lo,hi=map(int,v[2:5])
            require(0<=lo<hi<=SIZES[m],row)
            start=2500000 if m==13 and lo>=2500000 else 0
            expected=tuple(x-y for x,y in zip(counts[m,start,hi],counts[m,start,lo]))
            require(tuple(map(int,v[5:11]))==expected,row)
            if (lo,hi) in covered[m]:
                duplicates+=1
            covered[m].add((lo,hi))
    graphs=leaves=original=slices=0
    print("m  graphs  total  matched_leaves  original_leaves  uncovered_ranges")
    for m,n in SIZES.items():
        ref=n+counts[m,2500000 if m==13 else 0,n][0]
        if m==13:ref+=counts[m,0,2500000][0]
        original+=ref
        g=l=pos=0
        gaps=[]
        for a,b in sorted(covered[m]):
            require(pos<=a,("overlap",m,pos,a,b))
            if a>pos:gaps.append((pos,a))
            pos=b;slices+=1
            start=2500000 if m==13 and a>=2500000 else 0
            g+=b-a
            l+=b-a+counts[m,start,b][0]-counts[m,start,a][0]
        if pos<n:gaps.append((pos,n))
        require(g<=n and l<=ref,(g,l))
        print(m,g,n,l,ref,len(gaps))
        if args.list_gaps:
            for a,b in gaps:print("unrepeated",m,a,b)
        graphs+=g;leaves+=l
    require(sum(SIZES.values())==6070759 and original==1854203314,(SIZES,original))
    print("slices",slices,"duplicate slices omitted",duplicates)
    print("graphs",graphs,"of",sum(SIZES.values()),"leaves",leaves,"of",original)
    if graphs==sum(SIZES.values()) and leaves==original:
        print("ALL ranges independently accounted for, same-verifier replay")
    else:
        print("PARTIAL same-verifier replay. The original campaign is separate.")
        if args.require_all:raise SystemExit(1)

if __name__=='__main__':main()
