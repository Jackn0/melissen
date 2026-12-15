from choices import *
def stats(m,n):
 random.seed(827331+m)
 sample=Counter();frac={};worse={}
 for idx,f in enumerate(roots(m)):
    if idx>=n:break
    shape=random.choice([(0,1,1),(1,1,1),(.05,.05,1),(.002,.008,1),(.22,.58,1)])
    a,b,c=shape;g=1/(a+b+c+2*math.sqrt(a*b+b*c+c*a))
    ts=tuple(g*2**(-i/6) for i in range(8,52))
    D0=oriented(f,shape,ts)
    if not D0:continue
    d,values,_,p,k,P,R,ring,M,f=D0
    sample[d]+=1
    seq=[x[3][p:] for x in M]
    if d==4:
       l=(math.sqrt(P[0]*P[1]-1)+math.sqrt(P[2]*P[1]-1))/P[1]
       q=[l,2/l]
       weights=[1,q[0]/q[1],q[0]**2/q[1]**2,q[0]**4/q[1]**4,(q[0]-1)/(q[1]-1),(q[0]**2-1)/(q[1]**2-1)]
       compare=[min((u+w*v)/(1+w) for u,v in zip(*seq)) for w in weights]
       compare+=[min(seq[1 if q[0]>q[1] else 0])]
    else: compare=[min(sum(v)/5 for v in zip(*seq))]
    for i,z in enumerate(compare):
       key=d,i
       if z<-1e-8: sample[key]+=1
       if key not in frac or frac[key]>z: frac[key]=z;worse[key]=D0
 print(m,sample,frac,flush=True)
 for key in [(4,0),(5,0)]:
    if sample[key]:print("example",key,worse[key],flush=True)
 variations.cache_clear();evaluate.cache_clear()
if __name__=="__main__":
 signal.alarm(600)
 setup()
 for m in map(int,sys.argv[1:]):stats(m,4000)
