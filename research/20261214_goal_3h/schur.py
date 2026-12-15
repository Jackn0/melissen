"""Finite motion comparison for L with three finite outer disks.
Numerical exploration. Use -B to leave older directories untouched."""
import numpy as np
from explore import *

def embed(f,s,rs):
    r=np.array(tuple(1/k for k in s)+tuple(rs))
    p=np.zeros(len(r),dtype=complex)
    p[1]=r[0]+r[1]
    def locate(i,j,k):
        d=r[i]+r[j]
        h=math.sqrt(r[i]*r[j]*r[k]/(d+r[k]))
        p[k]=p[i]+(p[j]-p[i])*(r[i]+r[k])/d*(r[i]+1j*h)/(r[i]-1j*h)
    locate(0,1,2)
    seen={0,1,2}
    while len(seen)<len(p):
        n=len(seen)
        for t in f:
            for u in range(3):
                i,j,k=t[u:]+t[:u]
                if k not in seen and i in seen and j in seen:
                    locate(i,j,k)
                    seen.add(k)
        assert n<len(seen)
    e=sorted({tuple(sorted(x)) for t in f for x in itertools.combinations(t,2) if max(x)>=3})
    if max(abs(abs(p[i]-p[j])/(r[i]+r[j])-1) for i,j in e)>1.e-6:raise ArithmeticError()
    return p,r,e

def stress(p,r,e):
    m=len(r)
    M=np.zeros((len(e),m,3))
    for k,(i,j) in enumerate(e):
        u=(p[j]-p[i])/(r[i]+r[j])
        M[k,i]=(-u.real,-u.imag,-1)
        M[k,j]=(u.real,u.imag,-1)
    K=M[:,3:,:].reshape((len(e),-1))
    b=np.zeros(len(e))
    b[2::3]=-2*r[3:]
    return np.linalg.solve(K.T,b)

def cut(f,s):
    rs=S.evaluate(f,s,())[0]
    i=rs.index(min(rs))+3
    opts=list(alt(f,i))
    if not opts:return 'deg',None
    p,r,e=embed(f,s,rs)
    w=stress(p,r,e)
    if min(w)<0.:return 'negative',None
    ring=opts[0][0]
    m=len(r)
    inside=sorted(set(range(3,m))-ring-{i})
    stay=sorted(set(range(m))-set(inside))
    L=np.zeros((m,m))
    R=np.zeros((m,m))
    cost=np.zeros(m)
    a=np.zeros(m,dtype=complex)
    for (j,k),h in zip(e,w):
        if i in (j,k):
            y=k if j==i else j
            cost[y]=h
            a[y]=h*(p[y]-p[i])/(r[y]+r[i])
        else:
            for mat,g in ((L,h/(r[j]+r[k])),(R,h*r[j]*r[k]/(r[j]+r[k]))):
                mat[j,j]+=g;mat[k,k]+=g;mat[k,j]-=g;mat[j,k]-=g
    def energy(x,M):
        return .5*np.vdot(x,M@x).real
    def schur(x,M):
        z=x.copy()
        z[inside]=0
        if inside:z[inside]=np.linalg.solve(M[np.ix_(inside,inside)],-(M@z)[inside])
        return energy(z,M)
    results=[]
    for _,g in opts:
        rr=S.evaluate(g,s,())[0]
        y,q,_=embed(g,s,rr)
        v=np.insert(y,i,p[i])-p
        b=np.insert(q,i,r[i])-r
        phi=b/r
        B0=np.dot(cost,b+.5*b*phi)-np.vdot(a,v).real-r[i]**2
        E=energy(v,L)+energy(phi,R)
        E0=schur(v,L)+schur(phi,R)
        actual=np.dot(q,q)-np.dot(r[3:],r[3:])-np.dot(r[:3],r[:3])
        if abs(B0+E-actual)>1.e-6*r[i]**2:raise ArithmeticError((B0,E,actual))
        def add(t):
            a,b,c=(1/q[j] for j in t)
            return 1/(a+b+c+2*math.sqrt(a*b+a*c+b*c))**2
        g1=max(add(t) for t in g[-2:])
        g2=max(add(t) for t in g)
        results.append(np.array([B0+g1,B0+E0+g1,B0+E0+g2,actual+g1,actual+g2,E-E0])/r[i]**2)
    return 'ok',np.array(results)

if __name__=='__main__':
    S.setup()
    for s in ((1,1,1),(.05,.05,1),(.2,.7,1)):
       for n in range(3,13):
           B=[]
           c=collections.Counter()
           for f in itertools.islice(S.roots(n),500):
               key,v=cut(f,s)
               c[key]+=1
               if key=='ok':B.append(v)
           if B:
               T=np.array(B).max(axis=1)
               print(s,n,dict(c),np.count_nonzero(T< -1e-7,axis=0),'min',T.min(axis=0).round(5),'loss',round(T[:,-1].max(),5),flush=True)

