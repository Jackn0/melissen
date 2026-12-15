from sweep import *
import gzip,json


def primitive(n):
    with gzip.open(D/"four"/f"core{n}.jsonl.gz","rt") as f:
        for line in f: yield tuple(map(tuple,json.loads(line)))


def run(start,end):
    setup()
    for n in range(start,end+1):
        group=list(primitive(n))
        print("n",n,len(group),flush=True)
        for angles in ((60,60,60),(45,45,90),(30,60,90),(10,30,140),(5,15,160)):
            ts=param(angles)
            counts=Counter()
            seen=set()
            smallest=None
            for f in group:
                if angles[0]==60:
                    if f in seen: continue
                    seen.update(orbit(f))
                base=score(f,ts,n)[-1]
                values=[]
                for (a,b,c,e),g,h in topology(f):
                    raw=score(g,ts,n)[-1]
                    red=score(h,ts,n)[-1]
                    values.append((raw-base, red-base, a,b,c,e,len(h)))
                maxraw=max(v[0] for v in values)
                maxred=max(v[1] for v in values)
                if maxraw < -1.e-8:
                    counts['raw']+=1
                    if counts['raw']==1: print("RAW",angles,base,maxraw,maxred,f,flush=True)
                if maxred < -1.e-8:
                    print("RED",angles,base,maxraw,maxred,f,flush=True)
                    return
                if max(v[1] for v in values if v[2]<3) < -1.e-8:
                    counts['wall']+=1
                if max(v[1] for v in values if v[4]<3 or v[5]<3) < -1.e-8:
                    counts['toward-wall']+=1
                smallest=min(smallest or (maxred,f),(maxred,f))
            print("stats",angles,dict(counts),'smallest',smallest[0],flush=True)
            score.cache_clear();radii.cache_clear()
        topology.cache_clear()


if __name__=="__main__":
    run(*map(int,sys.argv[1:]))
