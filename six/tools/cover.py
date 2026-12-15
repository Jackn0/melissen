"""Discovery of rational reverse certificates with bilinear matching.
All decisions are rechecked by Lean. Floating point is only a search tool."""
import os
from pathlib import Path
os.environ['OPENBLAS_NUM_THREADS']='1'
import numpy as np
import scipy.sparse as sp
import clarabel as cl
from functools import lru_cache as cache
import time,json,gzip
D=4096
S=1<<26
K=16*S
START=(D//2,D,3*D//8,D)
def forbidden(box):
    l,h,d,u=box
    return d>h or u*u+2*u*h<D*D
@cache(None)
def bern(l,h):
    # Coefficients of (1-Z)^i Z^(4-i), with the binomials already absorbed.
    bin=(1,4,6,4,1)
    p=[bin[i]*(D**4+l**(4-i)*h**i) for i in range(5)]
    q=[2*D*D*t for t in (l*l,2*l*l+2*l*h,l*l+4*l*h+h*h,2*l*h+2*h*h,h*h)]
    s=[4*D**3*t for t in (l,3*l+h,3*l+3*h,l+3*h,h)]
    t=[4*D*w for w in (l**3,l**3+3*l*l*h,3*l*l*h+3*l*h*h,3*l*h*h+h**3,h**3)]
    return tuple((p[i]+q[i],p[i]-3*q[i],s[i]-t[i]) for i in range(5))

def powers(a,u):
    return (sum(j*u**(j-1)*D**(20-j) for j in range(4,4*a+1,4)),
            sum((j-1)*u**j*D**(20-j) for j in range(4,4*a+1,4)))
def jet(box,m):
    l,h,d,e=box
    a,b,c,k=m;u=(l+h)//2;v=(d+e)//2;w=(D*D-u*v)//(u+v)
    A,a0=powers(a,u);B,b0=powers(b,v);C,c0=powers(c,w)
    H=(u+v)**2;J=(D+l)**4
    nc=2*D*D*(u+v)
    return (H*J*D**20, ((D**20-a0-b0-c0)*H + C*nc)*J + k*l**4*H*D**20,
            (A*H-C*(D**2+v**2))*J, (B*H-C*(D**2+u**2))*J)
def corner(box):
    l,h,d,u=box
    return ((l,d),(h,d),(l,u),(h,u))
@cache(None)
def lower(n,box):
    l,h,d,e=box
    u=(l+h)//2;v=(d+e)//2;w=(D*D-u*v)//(u+v)
    cand=[((z/D)**(4*j),i) for i,z in enumerate((u,v,w)) for j in range(1,n)]
    cand+=[((l/(D+l))**4,3)]*(n-1)
    m=[0]*4
    for a,i in sorted(cand,reverse=True)[:n-1]:m[i]+=1
    R,A,B,C=jet(box,m)
    score=[(A+B*x+C*y)/R for x,y in corner(box)]
    return tuple(m),np.array(score)
def split(box):
    l,h,d,u=box
    x=(l+h)//2;y=(d+u)//2
    if (h-l)*1.4>=(u-d):return 0,(l,x,d,u),(x,h,d,u)
    return 1,(l,h,d,y),(l,h,y,u)

@cache(None)
def shape_matrix(n,g):
    q=n*3
    nvar=q*4
    base=[b-3 for a,b in g if a==0];pairs=[(a-3,b-3) for a,b in g if a>=3]
    walls=[[b-3 for a,b in g if a==k] for k in (1,2)]
    lin=n*4+4*len(base)+12*sum(map(len,walls))
    rows=lin+12*len(pairs)+4*(n+1)
    A=np.zeros((rows,nvar));b=np.zeros(rows)
    k=0; idx=np.arange(n)
    for i in range(4):
        off=i*q
        A[k+idx,idx+off]=-1;k+=n
        for j in base:
            A[k,off+j]=-1;A[k,off+n+j]=-1;b[k]=-1;k+=1
    slots=[]
    for dim,vs in enumerate(walls):
        ends=[(0,1),(2,3)] if dim==0 else [(0,2),(1,3)]
        for a,r in ends:
            for j in vs:
                b[k:k+6]=-1
                slots.append((dim,k,a*q+j,r*q+j))
                k+=6
    assert k==lin
    cones=[cl.NonnegativeConeT(lin)]
    for v in range(4):
        for a,c in pairs:
            A[k,v*q+a]=A[k,v*q+c]=-1
            A[k+1,v*q+n+a]=A[k+2,v*q+2*n+a]=1
            A[k+1,v*q+n+c]=A[k+2,v*q+2*n+c]=-1
            k+=3
            cones.append(cl.SecondOrderConeT(3))
    cap=[]
    for v in range(4):
        cap.append(k)
        A[k+1+idx,idx+v*q]=-1
        k+=1+n
        cones.append(cl.SecondOrderConeT(n+1))
    assert k==rows
    s=cl.DefaultSettings();s.verbose=False
    s.tol_gap_abs=s.tol_gap_rel=s.tol_feas=5e-8
    s.max_iter=40
    # Objective minimizes a common small quadratic term.
    Q=sp.diags(([.01]*n+[0.]*(2*n))*4,format='csc')
    return Q,np.zeros(nvar),A,b,cones,s,slots,cap

@cache(None)
def coefs(axis,l,h):
    t=np.array(bern(l,h),dtype=float)
    if axis==1:t[:,2]*=-1
    u=np.vstack([t,[0,0,0]]);v=np.vstack([[0,0,0],t])
    den=-(u[:,0]+v[:,0])[:,None]
    return u/den,v/den

def vertex_sol(n,g,box):
    m,bound=lower(n,box)
    if np.min(bound)<=0:return None
    Q,c,A,b,cones,s,slots,cap=shape_matrix(n,g)
    l,h,d,e=box
    W=[coefs(0,l,h),coefs(1,d,e)]
    for axis,k,i,j in slots:
        p,q=W[axis]
        A[k:k+6,i:i+3*n:n]=p
        A[k:k+6,j:j+3*n:n]=q
    b[cap]=np.sqrt(bound)-8e-6
    r=cl.DefaultSolver(Q,c,sp.csc_matrix(A),b,cones,s).solve()
    if r.status not in (cl.SolverStatus.Solved,cl.SolverStatus.AlmostSolved):return None
    x=np.array(r.x).reshape(4,3,n).transpose((0,2,1))
    raw=np.rint(x*S).astype('int64').tolist()
    for w in raw:
        for z in w:
            z[0]+=192
            if z[0]<0 or abs(z[1])>=K or abs(z[2])>=K:return None
    if not exact(n,g,box,m,raw):return None
    return [m,raw]
def exact(n,g,box,m,raw):
    R,A,B,C=jet(box,m)
    for (x,y),w in zip(corner(box),raw):
        if sum(v[0]**2 for v in w)*R>S*S*(A+B*x+C*y):return False
    for a,b in g:
        if a>=3:
            for v in raw:
                p,q=v[a-3],v[b-3]
                if (p[1]-q[1])**2+(p[2]-q[2])**2>(p[0]+q[0])**2:return False
        elif a==0:
            if any(v[b-3][1]+v[b-3][0]<S for v in raw):return False
        else:
            for j,k in ([(0,1),(2,3)] if a==1 else [(0,2),(1,3)]):
                z=[0]*6
                for i,(H,M,N) in enumerate(bern(*box[(a-1)*2:a*2])):
                    for off,v in enumerate([j,k]):
                        r,x,y=raw[v][b-3]
                        z[i+off]+=M*x+(1 if a==1 else -1)*N*y+H*(r-S)
                if min(z)<0:return False
    return True
def covers(n,g,bx=START,depth=0):
    if forbidden(bx):return None
    if depth>25:
        raise ValueError((n,depth,bx,g))
    if depth>=2:
        sol=vertex_sol(n,g,bx)
        if sol:return sol
    k,left,right=split(bx)
    return [k,covers(n,g,left,depth+1),covers(n,g,right,depth+1)]
def stats(t):
    if t==None:return (1,0,0)
    if len(t)==2:return (0,1,0)
    u,v=stats(t[1]),stats(t[2])
    return (u[0]+v[0],u[1]+v[1],max(u[2],v[2])+1)
@cache(None)
def readcat(n):
    return json.loads(Path('certs',f'catalog{n}.json').read_text())
def run(n,i,write=False):
    g=tuple(map(tuple,readcat(n)[i][0]))
    t0=time.time()
    cert=covers(n,g)
    if write:
        file=Path('certs',f'n{n}',f'{i}.json.gz')
        with gzip.open(file.with_suffix('.tmp'),'wt') as f:json.dump(cert,f,separators=(',',':'))
        file.with_suffix('.tmp').replace(file)
    print(n,i,*stats(cert),round(time.time()-t0,3),flush=True)
if __name__=='__main__':
    for i in [279,281,295,318,319,335,378,398]:run(5,i)
    for i in [1536,1606,1540,1694,1906,1913,1964,2400,2501,2529]:run(6,i)

