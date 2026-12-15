from choices import *
import itertools
def search(m,n):
 random.seed(991+m)
 sample=Counter();frac={};worse={}
 for idx,f in enumerate(roots(m)):
    if idx>=n:break
    shape=random.choice([(0,1,1),(1,1,1),(.05,.05,1),(.002,.008,1),(.22,.58,1)])
    a,b,c=shape;g=1/(a+b+c+2*math.sqrt(a*b+b*c+c*a))
    ts=tuple(g*2**(-i/5) for i in range(4,41))
    R,V=evaluate(f,shape,ts)
    q=next((i for i,t in enumerate(ts) if t<min(R)),None)
    if q is None:continue
    for x,G in itertools.groupby(variations(f,5),lambda s:s[0]):
        Q=list(G)
        ts=tuple(R[x-3]*2**(-i/8) for i in range(16))
        R,V=evaluate(f,shape,ts)
        q=0
        d=Q[0][1]
        ring={j for tri in f if x in tri for j in tri if j>=3 and j!=x}
        p=1
        if p is None:continue
        w='lo' if R[x-3]<=1.0000001*min(R) else ('loc' if all(R[x-3]<=1.0000001*R[j-3] for j in ring) else 'hi')
        Z=[]
        for i,d,j,h in Q:
            _,W=evaluate(h,shape,ts)
            Z.append([(y-v)/t**.72 for y,v,t in zip(W,V,ts)])
        sample[(d,w)]+=1
        z=[sum(y)/len(y) for y in zip(*Z)]
        for k,r in enumerate((0,)):
            b=min(z[r:]);key=d,w,k
            if b<-1.e-9: sample[key]+=1
            if key not in frac or frac[key]>b:
                frac[key]=b;worse[key]=(shape,f,R,x,ts[z.index(b)],Z)
 print(m,sample,frac,flush=True)
 for key in worse:
    if key[2]==0 and frac[key]<-1.e-9:print("bad",key,worse[key],flush=True)
 variations.cache_clear();evaluate.cache_clear()
if __name__=="__main__":
 signal.alarm(600)
 setup()
 for m in map(int,sys.argv[1:]):search(m,3000)
