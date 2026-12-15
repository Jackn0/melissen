"""Exploratory only. Five-degree central star with a five-neighbor shell."""
import math,random,cmath,sys,signal
from itertools import combinations
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"minimum"))
from wall_probe import tangent,close
from math import sqrt,sin,cos,asin,atan2,pi,hypot
random.seed(98721)

def angle(r,u,v):
    return asin(sqrt((u/(r+u))*(v/(r+v))))
def req(r,s,t,a):
    if a<=angle(r,s,1)+angle(r,t,1): return 1.
    X=sqrt(s/(r+s));Y=sqrt(t/(r+t))
    if a>=asin(X)+asin(Y):return 1.e9
    w=sin(a)**2/(X*X+Y*Y+2*X*Y*cos(a))
    return r*w/max(1.e-12,1-w)
def outer(a,k,e):
    k%=5;u=a[k-1];v=a[k];w=a[(k+1)%5]
    h=pi-angle(v,1,u)-angle(v,1,w)-angle(v,u,e)
    return req(v,e,w,h)
def check(a,e):
    for i in range(5):
        s=a[i]
        ring=[1,a[i-1],e[i-1],e[i],a[(i+1)%5]]
        if abs(sum(angle(s,x,ring[j-1]) for j,x in enumerate(ring))-pi)>1e-6:return False
    return True

def circle_pair(A,B,r):
    x,y,a=A;u,v,b=B
    l=sqrt((x-u)**2+(y-v)**2)
    t=.5+((a+r)**2-(b+r)**2)/(2*l*l)
    h=sqrt(max(0,(a+r)**2-t*t*l*l))/l
    return x+t*(u-x)+h*(v-y),y+t*(v-y)-h*(u-x),r

def sample(a):
    if len(a)==4:
        angle_needed=pi-sum(angle(1,a[i],a[i+1]) for i in range(3))
        if angle_needed<angle(1,a[3],1)+angle(1,a[0],1):return
        a.append(req(1,a[3],a[0],angle_needed))
    if abs(sum(angle(1,x,a[i-1]) for i,x in enumerate(a))-pi)>1e-6:return
    l,r=1,20.
    def calc(t):
        e=[t]
        for i in range(1,6):e.append(outer(a,i,e[-1]))
        return e
    if calc(r)[-1]>r:
        r=1.e6
        if calc(r)[-1]>r:return
    for _ in range(58):
        mid=(l+r)/2
        if calc(mid)[-1]>mid:l=mid
        else:r=mid
    e=calc((l+r)/2)[:5]
    if not check(a,e):return
    A=[];phi=0
    for i,x in enumerate(a):
        A.append(((1+x)*cos(phi),(1+x)*sin(phi),x))
        phi+=2*angle(1,x,a[(i+1)%5])
    E=[circle_pair(A[i],A[(i+1)%5],e[i]) for i in range(5)]
    if min(close(u,v) for u,v in combinations(A+E,2))<-1.e-6:return
    return A,E

def zone(t,E):
    x,y,r=t
    winding=0
    for i,p in enumerate(E):
        u,v,_=p;U,V,_=E[(i+1)%5]
        cross=(U-u)*(y-v)-(V-v)*(x-u)
        if v<=y<V and cross>0: winding+=1
        if V<=y<v and cross<0: winding-=1
    return winding==1

def candidates(E,f):
    q=E+f
    vv=[]
    for t in combinations(q,3):
        for z in tangent(*t):
            if z[2]<0.03 or not zone(z,E):continue
            if all(close(z,u)>-1e-6 for u in q) and all(hypot(z[0]-u[0],z[1]-u[1])>1.e-6 for u in vv):
                vv.append(z)
    return sorted(vv,key=lambda w:-w[2])

def greedy(E,k=6):
    f=[]
    for _ in range(k):
        C=candidates(E,f)
        if not C:break
        f.append(C[0])
    return f

def assess(a):
    s=sample(a)
    if not s:return
    A,E=s
    total=1+sum(t**2 for t in a)
    g=greedy(E)
    gg=sum(t[2]**2 for t in g)
    return gg/total,a,A,E,g

def main(n):
    s=1/(1/sin(pi/5)-1)
    print("regular",assess([s]*5),flush=True)
    ming=5;count=0;below=0
    for i in range(n):
        a=[1+random.random()**2*random.choice([.8,1.2,2,3,5]) for _ in range(4)]
        ans=assess(a)
        if not ans:continue
        count+=1
        if ans[0]<1:below+=1
        if ans[0]<ming:
            ming=ans[0]
            print(i,"min",ans,flush=True)
    print("tested",n,count,"below",below,"minimum",ming)
if __name__=="__main__":
    signal.alarm(180)
    main(int(sys.argv[1]) if len(sys.argv)>1 else 1000)
