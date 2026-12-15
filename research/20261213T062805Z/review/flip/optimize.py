from raw import *


def construct(f,ts,nmax):
    r=list(radii(f,ts))
    fs=list(f)
    heap=[]
    t=0
    def push(face):
        nonlocal t
        value=next(growth([face],r,ts,1))
        heappush(heap,(-value,t,face))
        t+=1
    for face in f:push(face)
    for i in range(len(r),nmax):
        neg,_,face=heappop(heap)
        r.append(-neg)
        a,b,c=face
        fs.remove(face)
        for new in ((a,b,i+3),(b,c,i+3),(c,a,i+3)):
            push(new)
            fs.append(new)
        yield i+1,canonical(orientation(fs)), -neg,-heap[0][0]


def optimize(start,end,budget=40):
    setup()
    for m in range(start,end+1):
        for angles in ((60,60,60),(45,45,90),(30,60,90),(10,30,140),(5,15,160),(57,60,63)):
            ts=param(angles)
            for f0 in primitive(m):
                for n,f,r,next_r in construct(f0,ts,budget):
                    if r<next_r+1.e-8: continue
                    base=score(f0,ts,n)[-1]
                    results=[]
                    skip=False
                    for e,g in flip(f):
                        h=peel(g)
                        if h==f0: continue
                        red=score(h,ts,n)[-1]-base
                        if red>=-1.e-8:
                            skip=True;break
                        results.append((red,e,h))
                    if not skip:
                        print("FOUND",n,m,angles,base,len(results),max(q[0] for q in results),f,r,next_r,flush=True)
                        return
            print("none",m,angles,flush=True)

if __name__=='__main__':optimize(*map(int,sys.argv[1:]))
