"""Independent rooted triangulation audit, using a breadth-first canonical code.

Input consists of faces in a disk, plus fixed exterior face (0,2,1).
See ../four/SECTORS.md sec. 2 for the Tutte enumeration used here.
"""
from collections import deque
import gzip
import json
from math import factorial
from pathlib import Path

HERE=Path(__file__).resolve().parent
FOUR=HERE.parent/"four"

def check(ok, *context):
    if not ok:
        raise ValueError(context)

def counts(bound):
    # Work in Z[z]/z^(bound+1). Eliminate the coefficient of each degree in
    # T(z)-1 as a multiple of z^m T(z)^(2m+1), without using the generator.
    def product(a,b):
        return [sum(a[i]*b[k-i] for i in range(k+1)) for k in range(bound+1)]
    t=[2*factorial(4*n+1)//(factorial(n+1)*factorial(3*n+2)) for n in range(bound+1)]
    rem=t.copy()
    rem[0]-=1
    square=product(t,t)
    cur=t
    ans={}
    for m in range(1,bound+1):
        cur=product(cur,square)
        ans[m]=rem[m]
        for j in range(m,bound+1):
            rem[j]-=ans[m]*cur[j-m]
    check(not any(rem) and ans[1]==1 and ans[2]==0,"recurrence")
    return ans

def code(n,faces):
    check(len(faces)==2*n+1,"face count")
    size=n+3
    # rot[v] sends a neighbor to the next neighbor in the oriented link.
    rot=[{} for i in range(size)]
    for u,v,w in [*faces,(0,2,1)]:
        check(0<=min(u,v,w) and max(u,v,w)<size and len({u,v,w})==3,"triangle")
        for a,b,c in ((u,v,w),(v,w,u),(w,u,v)):
            check(b not in rot[a],"repeated face dart")
            rot[a][b]=c
    for v,r in enumerate(rot):
        check(len(r)>=4 and r.keys()==set(r.values()),"link degree",v)
        start=next(iter(r))
        z=start
        for j in range(len(r)):
            check(v in rot[z] and len(r.keys() & rot[z].keys())==2,"edge",v,z)
            z=r[z]
            check((z==start)==(j+1==len(r)),"link fails to be one cycle",v)
    # Canonically label vertices by a queue of boundary darts, starting
    # with the three outer edges. The opposite vertices give a complete code.
    label={0:0,1:1,2:2}
    queue=deque([(0,1),(1,2),(2,0)])
    seen={(1,0),(2,1),(0,2)}
    out=[]
    while queue:
        u,v=queue.popleft()
        if (u,v) in seen:
            continue
        w=rot[u][v]
        seen.update(((u,v),(v,w),(w,u)))
        out.append(label.setdefault(w,len(label)))
        queue.extend(((u,w),(w,v)))
    check(len(seen)==6*n+6 and len(out)==2*n+1 and len(label)==size,"connected")
    check(size-len(seen)//2+len(seen)//3==2,"Euler")
    return bytes(out)

def main():
    tally=counts(10)
    for n in range(3,11):
        with gzip.open(FOUR/f"core{n}.jsonl.gz","rt") as f:
            labels=[code(n,json.loads(line)) for line in f]
        check(len(labels)==len(set(labels))==tally[n],"root count",n)
        local=HERE/f"core{n}.jsonl"
        if n<=8:
            other=[code(n,json.loads(line)) for line in local.read_text().splitlines()]
            check(len(other)==len(labels) and set(other)==set(labels),"list disagreement",n)
        print("OK",n,len(labels),flush=True)
    print("Accepted rooted maps",sum(tally[n] for n in range(3,11)),flush=True)

if __name__=="__main__":
    main()
