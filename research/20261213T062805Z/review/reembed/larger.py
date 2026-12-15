"""Floating tests in non-enumerable ranges. No proof claims."""
from stress import *
def random_insert(f,c,darts):
    order=[random.choice([v for u,v in darts if u==c])]
    while darts[c,order[-1]]!=order[0]:order.append(darts[c,order[-1]])
    choices=[]
    for j in range(2,len(order)-1):
        v=order[j]
        if (order[0],v) not in darts:choices.append(j)
    k=random.choice(choices)
    cut=tuple(order[:k+1])
    a=order[0];b=order[k]
    n=(len(f)-2)//2+3
    t=tuple((n,cut[i],cut[i+1]) for i in range(k))
    return tuple(e for e in f if c not in e or e[(e.index(c)+1)%3] not in set(cut[:-1]))+t+((c,a,n),(c,n,b))
def randomize(f,m,deep):
    while (len(f)-2)//2<m:
        d=orientation(f)
        n=(len(f)-2)//2+3
        c=random.randrange(max(0,n-6) if deep else 0,n)
        f=random_insert(f,c,d)
    return f
def tube(k,h):
    fs=[(k*h,(i+1)%k,i) for i in range(k)]
    for j in range(h-1):
        for i in range(k):
            a=j*k+i;b=j*k+(i+1)%k
            fs.extend(((a,b,b+k),(a,b+k,a+k)))
    fs+=[(k*h+1,(h-1)*k+i,(h-1)*k+(i+1)%k) for i in range(k)]
    return tuple(fs)
def tested(kind,groups,span=4):
    o=Counter();worst={}
    for f,q in groups:
        try:
            rr,_=evaluate(f,q,())
            if min(rr)*2000<max(rr):
                o['skip']+=1;continue
            i=rr.index(min(rr))+3
            res=costs(f,q,rr,i,span)
        except ArithmeticError as e:
            o['error']+=1;continue
        d=len(res)-2;o[d]+=1
        if res[0]<-1e-8:o[d,'bad']+=1
        if max(res[2:])<-1e-8:o[d,'both']+=1
        if d not in worst or worst[d][0]>res[0]:
            worst[d]=(res[0],q,res[1:],rr,f)
    print(kind,o,{d:(v[0],v[1],v[2]) for d,v in worst.items()},flush=True)
    for k,q in worst.items():
        if q[0]<0:print('bad',kind,k,q,flush=True)
    evaluate.cache_clear()
def normalize(f,a,b):
    d=orientation(f)
    c=d[b,a]
    del d[b,a],d[a,c],d[c,b]
    old=[a,b,c]
    names={j:i for i,j in enumerate(old)}
    for u,v in d:
        for i in (u,v):
            if i not in names:names[i]=len(names)
    g=canonical({(names[x],names[y]):names[z] for (x,y),z in d.items()})
    if not prim(g,(len(g)-1)//2):raise ArithmeticError('not primitive')
    return g
def tubes(kind):
    for k in range(4,13):
        for h in range(1,60//k+1):
            f=tube(k,h)
            for a,b in ((0,1),(k*h,0),(0,k*h),(1,0)):
                g=normalize(f,a,b)
                yield g,domain(kind)
def sampler(kind,m,count):
    seed=tube(4,1)
    for j in range(count):
        f=randomize(seed,m,j%4==0)
        a,b,c=random.choice(f)
        g=normalize(f,a,b)
        yield g,domain(kind)
if __name__=='__main__':
    signal.alarm(800)
    random.seed(197831)
    init()
    for kind in ('T','W','L'):
        tested('tube_'+kind,tubes(kind))
    for m in map(int,sys.argv[1:]):
        for kind in ('T','W','L'):
            tested(str(m)+kind,sampler(kind,m,1000))
