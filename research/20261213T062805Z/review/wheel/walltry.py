"""Exploration only. Superseded by corner.cpp. Some pre-certificate wall angles used a tangency assumption that fails for neighboring walls."""
from walls import *
from collections import Counter

def pick(W,beta=1):
    A,E,t,d,L=W
    for e,p,q,k,b in corners(*W):
        err=max(-min(k),-min(b),max(k)-1,max(b)-1,
           max(1-ID(E[i-1],E[(i+1)%5]) for i in range(5) if not (i==0 and beta>1)))
        if err>1e-7:continue
        if beta>1 and abs(b[1])>1e-5:continue
        yield e,p,q,k,b
def variants2(W,p,q,k):
    A,EE,t,d,L=W
    E=list(map(unpack,EE))
    total=1+sum(1/x**2 for x in k)
    D={}
    for name,C in variants(E):
        G=satellites(C,E)
        if G is None:continue
        if min(close(x,y) for x,y in combinations(G[1:],2))<-1e-6:continue
        y=[bend(pack(c),p,q) for c in G]
        if min(y)<=0:continue
        D[name]=(sum(1/j**2 for j in y)/total,1/y[0],G)
    return D

def examples(n):
    best={};keys=Counter();count=0
    for i in range(n):
        u=random.uniform(1.54,1.8)
        v=random.uniform(u,min(1.82,u+.08))
        a=1+random.random()*.1
        W=strip_walls(u,v,a)
        if not W:continue
        A,E,t,d,L=W
        for e,p,q,k,b in pick(W):
            D=variants2(W,p,q,k)
            count+=1
            if not D:
                print("none",u,v,a,e,p,q,k,b,d,list(variants(list(map(unpack,E)))))
                return
            key=max(D,key=lambda i:D[i][0])
            keys[(key,tuple(label for label in D if len(label)==3))]+=1
            for typ in ["best","wall","left","right"]:
                s=[D[l][0] for l in D if typ=="best" or (typ=="wall" and 0 in l and 4 in l) or (typ=="left" and 0 in l and 1 in l) or (typ=="right" and 3 in l and 4 in l)]
                y=max(s,default=0)
                if typ not in best or best[typ][0]>y:
                    best[typ]=(y,u,v,a,e,p,q,k,b,d,{name:row[0] for name,row in D.items()})
    print(n,count)
    print(*keys.most_common(10),sep='\n')
    print(*best.items(),sep='\n')
if __name__=="__main__":
    signal.alarm(180)
    examples(int(sys.argv[1]))
