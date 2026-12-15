from raw import *
from graphs import graphs

def decorated(start,end):
    setup()
    for n in range(start,end+1):
        group=[f for f in graphs(n) if 1<len(peel(f))<len(f)]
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
                if base<score(peel(f),ts,n)[-1]-1.e-8: continue
                values=[]
                for (a,b,c,e),g in flip(f):
                    raw=score(g,ts,n)[-1]
                    values.append((raw-base,a,b,c,e))
                maxraw=max(v[0] for v in values)
                if maxraw< -1.e-8:
                    print("RAW",n,angles,base,maxraw,f,peel(f),values,flush=True)
                    return
                smallest=min(smallest or (maxraw,f),(maxraw,f))
            print("stats",angles,dict(counts),"smallest",smallest[0] if smallest else None,flush=True)
            score.cache_clear();radii.cache_clear()

if __name__=="__main__":decorated(*map(int,sys.argv[1:]))
