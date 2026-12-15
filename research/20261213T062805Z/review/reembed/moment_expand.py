from choices import *
from itertools import permutations

def shapes(f,S,cf,new=False):
    rr,_=evaluate(f,S,(1.,))
    k=list(S)+[1/x for x in rr]
    rows=[[k[i] for i in p] for p in f]
    if new:
        def u(t):
            x,y,z=t
            return x+y+z+2*math.sqrt(x*y+x*z+y*z)
        i=min(range(len(rows)),key=lambda i:u(rows[i]))
        t=rows.pop(i)
        x,y,z=t
        a=u(t)
        rows.extend([[a,x,y],[a,y,z],[a,z,x]])
    for x,y,z in rows:
        s=math.sqrt(x*y+x*z+y*z)
        for i,j,l in permutations((x,y,z)):
            yield 1/(cf[0]*i+cf[1]*j+cf[2]*l+cf[3]*s)**2
def verify(f,S,c,t0,D):
    a=sorted(shapes(f,S,c))
    b=sorted(x for h in D for x in shapes(h,S,c,True));w=len(D)
    a=[x for x in a for _ in range(w)]
    assert len(a)==len(b)
    t=t0*t0
    # inequality sum min(a,t) >= sum min(b,t), equivalent using +2 constant items if needed
    pa=pb=0;lo=1.e9;index=0
    for j,x in enumerate(a):
        pa+=min(x,t)
        if j<len(a)-len(b):continue
        pb+=min(b[j-len(a)+len(b)],t)
        if pa<pb and pa-pb<lo:
            lo=pa-pb;index=j
    return lo/t/w/6,index
def run(m,n):
    random.seed(81+m);cnt=Counter();worst={}
    coeff=[(1,1,1,2),(0,1,1,0),(.5,.5,1,0),(1,1,1,0),(0,0,0,1),(1,4,9,12)]
    for i,f in enumerate(roots(m)):
        if i>=n:break
        shape=random.choice([(1,1,1),(0,1,1),(.02,.04,1),(0,.005,1),(.32,.47,1)])
        R,V=evaluate(f,shape,(1.,))
        z=min(range(m),key=R.__getitem__)+3
        D=[h for l,d,j,h in variations(f,5) if l==z]
        if not D:continue
        d=4 if len(D)==2 else 5
        cnt[d]+=1
        for j,c in enumerate(coeff):
            y=verify(f,shape,c,min(R),D)
            if y[0]<-1.e-10:
                cnt[(d,j)]+=1
                if (d,j) not in worst or worst[(d,j)][0]>y[0]:worst[d,j]=(*y,i,shape)
    print(m,cnt,worst,flush=True)
if __name__=="__main__":
 signal.alarm(500);setup()
 for i in map(int,sys.argv[1:]):run(i,250)
