from choices import *
def bare(m,n):
 random.seed(291+m)
 cnt=Counter();vals={}
 for i,f in enumerate(roots(m)):
    if i>=n:break
    shape=random.choice([(1,1,1),(0,1,1),(.02,.04,1),(0,.005,1),(.32,.47,1)])
    R,V=evaluate(f,shape,(1.,))
    rr=min(R);S=sum(x*x for x in R)
    opts=minimum_variations(f,shape,(1.,))
    Q=[]
    for d,j,H,_ in opts:
       r,v=evaluate(H,shape,(1.,))
       delta=(sum(x*x for x in r)-S)/rr**2
       Q.append(delta)
    if not Q:continue
    for k,z in enumerate((max(Q),sum(Q)/len(Q))):
       key=d,k
       if key not in vals or z<vals[key][0]:vals[key]=(z,i,shape,R,Q)
       if z<-1.e-8:cnt[key]+=1
 print(m,cnt,{k:v[0] for k,v in vals.items()},flush=True)
 for k,v in vals.items():
    if k[1]==0:print("example",k,v,flush=True)
 variations.cache_clear();evaluate.cache_clear()
if __name__=="__main__":
 signal.alarm(500);setup()
 for i in map(int,sys.argv[1:]):bare(i,2500)
