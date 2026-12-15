from raw import *
from collections import defaultdict


def observations(f,ts):
    n=(len(f)-1)//2
    r=radii(f,ts)
    base=sum(x*x for x in r)
    xy=[0,0,0]+r
    degree=Counter(i for face in f for i in face if i>=3)
    values=[]
    for e,g,h in topology(f):
        a,b,c,d=e
        if a<3 or min(c,d)>=3:continue
        w,z=sorted((c,d))
        raw=score(g,ts,n)[-1]-base
        red=score(h,ts,n)[-1]-base
        values.append((raw,red,w,a,b,z,xy[z],min(xy[a],xy[b]),max(xy[a],xy[b]),degree[a],degree[b],len(h)))
    metrics=defaultdict(list)
    for v in values:
        raw,red,w,a,b,z,t,x,y,i,j,L=v
        metrics["any"].append(raw)
        metrics["corner-link" if min(i,j)==4 else "deep-link"].append(raw)
        if any(group[1]>=-1.e-9 for group in values if group[5]==z) and raw>=-1.e-9: pass
        if t>=y-1.e-10: metrics["larger-all"].append(raw)
        if t>=x-1.e-10: metrics["larger-one"].append(raw)
        if t>=max(val[6] for val in values)-1.e-10: metrics["largest-facing"].append(raw)
        if t/y>=max(val[6]/val[8] for val in values)-1.e-10: metrics["largest-ratio"].append(raw)
        if t/x>=max(val[6]/val[7] for val in values)-1.e-10: metrics["largest-ratio-2"].append(raw)
        if t*t/(x*y)>=max(val[6]**2/(val[7]*val[8]) for val in values)-1.e-10:metrics["largest-ratio-3"].append(raw)
        if w==2: metrics["wall2"].append(raw)
    yield "any",max(metrics["any"])
    for k in ("corner-link","deep-link","larger-all","larger-one","largest-facing","largest-ratio","largest-ratio-2","largest-ratio-3","wall2"):
        yield k,max(metrics[k], default=-10)
    if metrics["larger-all"]:
        yield "larger-all-min",min(metrics["larger-all"])


def run(start,end):
    setup()
    examples={}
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
                for metric,margin in observations(f,ts):
                    if metric=='any':
                        smallest=min(smallest or (margin,f),(margin,f))
                    if margin < -1.e-7:
                        counts[metric]+=1
                        if metric not in examples:
                            examples[metric]=(angles, f, margin)
                            print("first",metric,angles,margin,f,flush=True)
            print("stats",angles,dict(counts),'smallest',smallest[0],flush=True)
            score.cache_clear();radii.cache_clear()
        topology.cache_clear()


if __name__=="__main__":
    run(*map(int,sys.argv[1:]))
