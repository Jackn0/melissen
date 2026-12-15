"""Exploratory pair exchange for a five-star with a four-degree neighbor."""
from model import *
def candidate(a):
    if len(a)==4:
        need=pi-sum(angle(1,a[i],a[i+1]) for i in range(3))
        if need<angle(1,a[3],1)+angle(1,a[0],1):return
        a=a+[req(1,a[3],a[0],need)]
    if abs(sum(angle(1,x,a[i-1]) for i,x in enumerate(a))-pi)>1e-6:return
    x=[1/r for r in a]
    cot=[sqrt(r+s+r*s) for r,s in zip(x,x[1:]+x[:1])]
    l=(cot[4]+cot[0])/(1+x[0]);t=2/l
    y=1+t*t*(x[0]+x[1])-2*t*cot[0]
    if not 1.e-5<y<1:return
    A=[];phi=0
    for i,p in enumerate(a):
        A.append(((1+p)*cos(phi),(1+p)*sin(phi),p))
        phi+=2*angle(1,p,a[(i+1)%5])
    E=circle_pair(A[0],A[1],1/y)
    if abs(close(E,A[4]))>1e-7:return
    cavity=[E]+A[1:]
    if min(close(x,z) for x,z in combinations(cavity,2))<-1.e-7:return
    G=candidates(cavity,[])
    vals=[]
    for b in G:
        Q=candidates(cavity,[b])
        if not Q:continue
        v=(b[2]**2+Q[0][2]**2)/(1+a[0]**2)
        vals.append((v,b,Q[0]))
    return max(vals),a,E,G

def explore(n):
    best=None;ok=0;count=0;cols=[]
    for i in range(n):
        a=[1+random.random()**3*.6]+[1+random.random()**2*random.choice([.4,.8,1.6,2.,4.]) for _ in range(3)]
        D=candidate(a)
        if not D:continue
        if D[0][0]>1+1e-7:ok+=1
        count+=1
        cols.append(D[1]+[D[2][-1]])
        if best is None or D[0][0]>best[0][0]:best=D
    print(n,count,ok,best)
    for i,col in enumerate(zip(*cols)):print(i,min(col),max(col))
if __name__=="__main__":
    signal.alarm(120);explore(int(sys.argv[1]))
