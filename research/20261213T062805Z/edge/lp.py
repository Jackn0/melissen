"""Exploration only. Optimize oriented edge transfers on a finite sample of triangles."""
import numpy as np
from scipy.optimize import linprog
from collections import defaultdict
import sys

def powers(n):
    for i in range(n+1):
        for j in range((n-i)//2+1):
            for k in range((n-i-2*j)//2+1):
                for l in range((n-i-2*j-2*k)//2+1):
                    yield (i,j,k,l)

def terms(deg):
    for mask in range(2):
        for p in powers(deg-mask):
            yield mask,p

def basis(a,b,y,z,x,deg):
    vs=(a+b-1,(a-b)**2,((y+z)*.6)**2,((y-z)*.6)**2)
    u=[x*(y+z),x*(y-z)*(a-b)]
    return np.array([u[mask]*vs[0]**i*vs[1]**j*vs[2]**k*vs[3]**l for mask,(i,j,k,l) in terms(deg)]).T

def quad(t):
    return (1-t*t+2*(.25**2-t*t))/4

def wall(rows,t,deg):
    a,b=rows
    d=np.sqrt(a*b)
    K=quad(t)*(a+b)*d+t*t/2-(a*a*np.arctan(b/d)+b*b*np.arctan(a/d))/np.pi
    A=basis(a,b,a-1,b-1,2*d,deg)
    return np.c_[K,A]

def interior(rows,t,deg):
    a,b,c,alpha,offset=rows
    h=np.sqrt(a*b*c/(a+b+c))
    area=h*(a+b+c)
    K=quad(t)*area+t*t/2-sum(r*r*np.arctan(h/r) for r in (a,b,c))/np.pi
    beta=alpha-2*np.arctan(h/a)
    x=(a+b)*np.cos(alpha)
    y=(a+b)*np.sin(alpha)
    z=(a+c)*np.cos(beta)
    w=(a+c)*np.sin(beta)
    y0=np.maximum(np.maximum(a-1,b-1-y),c-1-w)
    y1=np.minimum(np.minimum(1-a,1-b-y),1-c-w)
    h0=y0+(y1-y0)*offset
    AB=basis(a,b,h0,h0+y,x,deg)
    BC=basis(b,c,h0+y,h0+w,z-x,deg)
    CA=basis(c,a,h0+w,h0,-z,deg)
    ok=y0<=y1+1e-11
    return np.c_[K,AB+BC+CA],ok

def frames(rng,total,t,deg):
    M=(1-t/2)**2
    npick=lambda: np.where(rng.random(total)<.5,t+(M-t)*rng.random(total),np.where(rng.random(total)<.5,t,M))
    a,b=npick(),npick()
    a[rng.random(total)<.33]=1
    yield wall([a,b],t,deg), np.array([a,b]).T, 'wall'
    # Reorder a from largest down to smallest, put the largest on the left endpoint.
    c=npick()
    a,b,c=np.sort([a,b,c],axis=0)[::-1]
    for k in range(4):
        if k==0:
            theta=rng.random(total)*np.pi
            theta+=np.where(rng.random(total)<.5,np.pi,0.)
        elif k==1:
            theta=np.arcsin((b-a)/(a+b))
        elif k==2:
            theta=np.arcsin(np.minimum(1,(2-a-b)/(a+b)))
        else:
            theta=np.arcsin((c-a)/(a+c))+2*np.arctan(np.sqrt(b*c/(a*(a+b+c))))
        if k>0:
            theta=np.where(rng.random(total)<.5,theta,np.pi-theta)
            if k==3:theta=np.where(rng.random(total)<.1, theta+4*np.arctan(np.sqrt(b*c/(a*(a+b+c)))),theta)
        off=rng.random(total)
        off[off<.35]=0
        off[off>.65]=1
        r=np.array([a,b,c,theta,off])
        mat,ok=interior(r,t,deg)
        yield mat[ok],r[:,ok].T,'triangle'

def solve(t,deg,rounds,n=8000):
    rng=np.random.default_rng(982)
    k=len(list(terms(deg)))
    cur=np.zeros(k)
    have=-1.
    active=[]
    for i in range(rounds):
        for mat,rows,name in frames(rng,n,t,deg):
            slack=mat[:,0]+mat[:,1:]@cur
            ids=np.argsort(slack)[:50]
            active.extend(mat[ids])
            if i==rounds-1:print(name,slack[ids[0]],rows[ids[0]])
        m=np.unique(np.array(active),axis=0)
        res=linprog(np.r_[np.zeros(k),-1],A_ub=np.c_[-m[:,1:],np.ones(len(m))],b_ub=m[:,0],bounds=[(-.5,.5)]*k+[(None,None)],method='highs')
        if not res.success:raise ArithmeticError(res.message)
        cur=res.x[:-1];have=res.x[-1]
        print(i,k,len(m),'gap',have,flush=True)
        if have<-.0001:break
        active=m[(m[:,0]+m[:,1:]@cur)<have+.0005].tolist()
    return cur
if __name__=='__main__':
 t=float(sys.argv[1])
 print(solve(t,int(sys.argv[2]),int(sys.argv[3])))

