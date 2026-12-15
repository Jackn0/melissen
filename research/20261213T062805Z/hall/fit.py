"""Guess only. A linear program on sampled strip faces using Hall angle balance."""
import ctypes as ct,sys
import numpy as np
from scipy.optimize import linprog
lib=ct.CDLL('/tmp/mel_hall.so')
vd=np.ctypeslib.ndpointer(np.float64,ndim=1,flags="C_CONTIGUOUS")
lib.eval.argtypes=[ct.c_int,vd,vd,vd,ct.c_double,vd]
lib.eval.restype=None
def h(a,b,c,t):
    a,b,c=(np.ascontiguousarray(q,dtype=float) for q in (a,b,c))
    r=np.empty_like(a)
    lib.eval(len(a),a,b,c,t,r);return r
def basis(a,b,y,z,x,mode):
    R=a+b-1
    D=a-b
    U=x*(y+z)
    V=x*(y-z)*D
    deg=mode%10
    out=[U*R**i*D**(2*j) for i in range(deg+1) for j in range((deg-i)//2+1)]
    out+=[V*R**i*D**(2*j) for i in range(deg) for j in range((deg-i-1)//2+1)]
    out+=[U*(y*y+z*z)]
    if mode//100:
        out += [U*(a*b)**-.25,U*np.sqrt(a*b),V*(a*b)**-.25,V*np.sqrt(a*b)]
        out += [U*(y*y+z*z)*R,U*(y*y+z*z)*D**2,V*(y*y+z*z),U*(y-z)**2,U*(y-z)**2*R,V*(y-z)**2]
    return np.array(out)
def ang(a,y,mode):
    n=(mode//10)%10
    out=[]
    if n:out=[np.sqrt(a),a,a**1.5,a**2,a**3]
    if n>=2:out+=[a*y*y,np.sqrt(a)*y*y,a**2*y*y,y*y]
    return np.array(out) if out else np.empty((0,len(a)))
def wall(a,b,t,mode):
    y=a-1;z=b-1;d=np.sqrt(a*b)
    D=h(np.zeros_like(a),a,b,t)-(a+b)*d*.5
    T=np.arctan(d/a)*4/np.pi
    return np.vstack([D,basis(a,b,y,z,2*d,mode),(ang(a,y,mode)-ang(b,z,mode))*(1-T)]).T
def tri(a,b,c,theta,frac,t,mode):
    d=np.sqrt(a*b*c/(a+b+c))
    beta=theta-2*np.arctan(d/a)
    x=(a+b)*np.cos(theta)
    y=(a+b)*np.sin(theta)
    z=(a+c)*np.cos(beta)
    w=(a+c)*np.sin(beta)
    l=np.maximum(np.maximum(a-1,b-1-y),c-1-w)
    u=np.minimum(np.minimum(1-a,1-b-y),1-c-w)
    ok=(l<=u+1.e-10)&(c>=t-1.e-9)&(c<=b+1.e-9)
    if not np.any(ok):return
    h0=l+(u-l)*frac
    a,b,c,x,y,z,w,h0,d=[q[ok] for q in (a,b,c,x,y,z,w,h0,d)]
    D=h(a,b,c,t)-(a+b+c)*d*.5
    mid=basis(a,b,h0,h0+y,x,mode)+basis(b,c,h0+y,h0+w,z-x,mode)+basis(c,a,h0+w,h0,-z,mode)
    aa=[ang(v,s,mode) for v,s in ((a,h0),(b,h0+y),(c,h0+w))]
    L=sum(q*(1-np.arctan(d/v)*4/np.pi) for q,v in zip(aa,(a,b,c)))
    for i,q in enumerate(aa):
        table=np.vstack([D,mid,L-q]).T
        ids=np.ones(len(a),dtype=bool) if not i else a<1
        if np.any(ids):yield table[ids],np.c_[a,b,c,y,w,h0,np.full_like(a,i)][ids]
        if not q.shape[0]:break
def generate(rng,n,t,mode):
    M=(1-t/2)**2
    rand=lambda:rng.random(n)
    def radius():
        u=rand()
        return np.where(u<.4,t+(M-t)*rand(),np.where(u<.7,t*(M/t)**rand(),np.where(u<.85,t,M)))
    a,b,c=radius(),radius(),radius()
    a[rand()<.4]=1
    yield wall(a,b,t,mode),np.c_[a,b,-np.ones(n),np.zeros((n,4))]
    a,b,c=np.sort([a,b,c],axis=0)[::-1]
    for k in range(6):
        ai,bi,ci=a,b,c
        if k==0:
            theta=2*np.pi*rand()
        elif k==1:
            theta=np.arcsin(np.minimum(1,(2-a-b)/(a+b)))
            theta=np.where(rand()<.5,theta,np.pi-theta)
        elif k==2:
            theta=np.arcsin((b-a)/(a+b))
            theta=np.where(rand()<.5,theta,np.pi-theta)
        elif k==3:
            ci=(a+b-a*b)**2/(4*a*b)
            theta=np.pi-np.arcsin((b-a)/(a+b))
        elif k==4:
            theta=np.arcsin((c-a)/(a+c))+2*np.arctan(np.sqrt(b*c/(a*(a+b+c))))
        else:
            ci=(a**-.5+b**-.5)**-2
            theta=np.arcsin((b-a)/(a+b))
        f=rand()
        f[f<.33]=0;f[f>.66]=1
        yield from tri(ai,bi,ci,theta,f,t,mode)
def guess(t,mode,steps=12,n=3500):
    rng=np.random.default_rng(8512)
    M=None;cur=None
    for s in range(steps):
        hard=[]
        for A,tag in generate(rng,n,t,mode):
            if cur is None:cur=np.zeros(A.shape[1]-1)
            val=A[:,0]+A[:,1:]@cur
            loc=np.argsort(val)[:20]
            hard.append(np.c_[A[loc],tag[loc]])
        M=np.vstack(hard if M is None else [M]+hard)
        M=np.unique(M,axis=0);A=M[:,:-7]
        res=linprog(np.r_[np.zeros(len(cur)),-1],A_ub=np.c_[-A[:,1:],np.ones(len(A))],b_ub=A[:,0],bounds=[(-20,20)]*len(cur)+[(None,None)],method='highs',options={'primal_feasibility_tolerance':1e-9})
        if not res.success:raise RuntimeError(res.message)
        cur=res.x[:-1];above=-res.fun
        if s%6==0 or above<0:print(s,'t',t,'mode',mode,'size',len(cur),'gap',above,flush=True)
        if above< -1.e-5:break
        M=M[A[:,0]+A[:,1:]@cur<above+.0001]
    print('final',t,mode,'gap',above,flush=True)
    if above<0:
        test=A[:,0]+A[:,1:]@cur
        if len(test)==len(M):
            v=-res.ineqlin.marginals
            for j in np.argsort(-v)[:6]:
                print('bad',v[j].round(4),M[j,-7:].round(6))
    if len(sys.argv)>3:print(cur)
    return cur
if __name__=='__main__':
    for t in map(int,sys.argv[1].split(',')):
        for mode in map(int,sys.argv[2].split(',')):guess(1/t,mode)

