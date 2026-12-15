"""Degree-four compression checks and exact radius/center recurrence. Python >= 3.9."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'20261213T062805Z/four'))
import cores

def require(ok):
    if not ok:
        raise ArithmeticError("certificate failed")

def compress(f):
    faces=tuple(map(tuple,f))+((0,2,1),)
    D=cores.darts(faces)
    n=len(f)//2+3
    neighbors=[set() for _ in range(n)]
    for i,j in D:
        neighbors[i].add(j)
    if n<=6: return faces,[],n
    V={i for i in range(3,n) if len(neighbors[i])==4}
    adj={v:neighbors[v]&V for v in V}
    left=set(V)
    paths=[]
    while left:
        start=min(v for v in left if len(adj[v])<2)
        run=[]
        v=start
        while True:
            run.append(v)
            left.remove(v)
            nxt=adj[v]&left
            require(len(nxt)<=1)
            if not nxt:break
            v=next(iter(nxt))
        a,b=run[0],run[-1]
        if len(run)>1:
            pole1,pole2=D[a,run[1]],D[run[1],a]
        else:
            pole1=min(neighbors[a])
            pole2=D[a,D[a,pole1]]
        u,z=D[a,pole1],D[pole1,b]
        require(not V&{u,z,pole1,pole2} and len({u,z,pole1,pole2})>=3)
        seq=[u]+run+[z]
        for v,x,y in zip(run,seq,seq[2:]):
            require(neighbors[v]=={x,y,pole1,pole2})
        paths.append((u,pole1,z,pole2,len(run)))
    b=n-len(V)
    require(len(paths)<=2*b-4)
    # Keep the exterior and the unaffected triangular faces. A path stores its oriented boundary.
    return tuple(t for t in faces if not V.intersection(t)),paths,b

def expand(data):
    base,paths,b=data
    names={0:0,1:1,2:2}
    def remap(t):
        return tuple(names.setdefault(x,len(names)) for x in t)
    ff=[remap(t) for t in base]
    w=b
    for i,a,j,c,length in paths:
        i,a,j,c=remap((i,a,j,c))
        seq=[i,*range(w,w+length),j]
        w+=length
        for v,z in zip(seq,seq[1:]):
            ff.extend([(v,z,a),(z,v,c)])
    require(len(names)==b)
    return cores.canonical(cores.darts(tuple(ff)))

def disk(x,y,r):
    return tuple(Q(t)/r for t in (1,x,y,x*x+y*y-r*r))
def wall(u,v,c=0):
    return tuple(map(Q,(0,-u,-v,-2*c)))
def dot(x,y):
    return x[1]*y[1]+x[2]*y[2]-(x[0]*y[3]+x[3]*y[0])/2
def plus(x,y):
    return tuple(a+b for a,b in zip(x,y))
def times(a,x):
    return tuple(a*b for b in x)
def matmul(M,N):
    cols=list(zip(*N))
    return tuple(tuple(sum(u*v for u,v in zip(row,col)) for col in cols) for row in M)
def power_apply(M,e,Y):
    while e:
        if e&1:Y=matmul(M,Y)
        e//=2
        if e:M=matmul(M,M)
    return Y
def chain_point(A,C,Y0,Y1,j):
    """j >= 0. Rows are inversive coordinates, first column equals curvature."""
    if j==0:return Y0
    I=-dot(A,C)
    a,b=2*(3-I)/(1+I),4/(1+I)
    M=((a,-1,b),(1,0,0),(0,0,1))
    return power_apply(M,j-1,(Y1,Y0,plus(A,C)))[0]

def test_chains():
    models=[]
    models.append((wall(1,0,-1),wall(-1,0,-1),lambda j:disk(0,2*j,1)))
    models.append((wall(Q(3,5),Q(4,5)),wall(Q(3,5),-Q(4,5)),
                     lambda j:disk(Q(5,3)*Q(1,4**j),0,Q(1,4**j))))
    # Inversion in the unit circle centered at (3/4,1). Both half-planes map to finite disks.
    inv=lambda a:(a[3],a[1],a[2],a[0])
    A,C,Y=models[0]
    models.append((inv(wall(1,0,-Q(7,4))),inv(wall(-1,0,-Q(1,4))),lambda j:inv(disk(-Q(3,4),2*j-1,1))))
    for A,C,Y in models:
        require(dot(A,A)==dot(C,C)==1)
        for j in range(101):
            v=chain_point(A,C,Y(0),Y(1),j)
            require(v==Y(j) and dot(v,v)==1 and dot(v,A)==dot(v,C)==-1)
        print("exact model I =",-dot(A,C),"points 0..100 PASS")
    s=Q(1,4096**2)
    r=s*(1+s)/(1-s)
    A,C=disk(-1-s,0,1),disk(1+s,0,1)
    Y0,Y1=disk(0,0,s),disk(0,r+s,r)
    I=-dot(A,C)
    u,v=Y0,Y1
    for j in range(2,257):
        t=plus(plus(times(2*(3-I)/(1+I),v),times(-1,u)),times(4/(1+I),plus(A,C)))
        require(t[0]>0 and dot(t,t)==1 and dot(t,A)==dot(t,C)==dot(t,v)==-1)
        if j in (2,5,13,29,127,256):require(chain_point(A,C,Y0,Y1,j)==t)
        u,v=v,t
    print("two separated finite poles I =",I,"points 0..256 PASS")

if __name__=='__main__':
    total=0
    for n in range(3,11):
        freq=Counter()
        for f in cores.read(n):
            pack=compress(f)
            require(expand(pack)==tuple(map(tuple,f)))
            freq[max([w[-1] for w in pack[1]],default=0)]+=1
            total+=1
        require(sum(freq.values())==cores.primitive(n))
        print("m",n,"templates",sum(freq.values()),"histogram of longest internal path",dict(sorted(freq.items())))
    print("all templates PASS",total)
    test_chains()

