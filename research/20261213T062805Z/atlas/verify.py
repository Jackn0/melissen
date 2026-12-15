"""Certified sweep for root cores, using integer half-angle tests.
The (optional) native helper only supplies untrusted witness guesses.
"""
from math import isqrt
import ctypes as C

T=1<<26                   # t_j = tan((pi-angle_j)/4)
Q=1<<40                   # x_i = sqrt(radius_i)
def ceiling(x,y):
    return (x+y-1)//y

def tA(b,c,up=False):
    if b+c==0:return T
    q=max(0,T*T-b*c)
    return min(T,(ceiling(q,b+c) if up else q//(b+c)))

def norm_product(p,q,a,b,c,d):
    # (p+iq) is carried as real and imaginary integer intervals.
    def mul(z,l,h):
        x,y=z
        return (x*(l if x>=0 else h),y*(h if y>=0 else l))
    x,y=mul(p,a,b)
    z,w=mul(q,c,d)
    h,j=mul(p,c,d)
    l,m=mul(q,a,b)
    return (x-w,y-z),(h+l,j+m)

class Problem:
    def __init__(self,f,n):
        self.n=n; self.f=f
        self.f0=[tuple(sorted(a)) for a in f]
        self.corner=[None]*3
        self.angles=[[] for _ in range(n)]
        self.links=[[] for _ in range(3)]
        for a,b,c in self.f0:
            if b<3:
                v=3-a-b
                self.corner[v]=c-3
                self.angles[c-3].append(('C',v))
            elif a<3:
                self.links[a].append((b-3,c-3))
                self.angles[b-3].append(('W',c-3))
                self.angles[c-3].append(('W',b-3))
            else:
                for i,j,k in ((a,b,c),(b,c,a),(c,a,b)):
                    self.angles[i-3].append(('D',j-3,k-3))
        self.anchor=self.corner[0]
        self.native=(C.c_int*(3*len(f)))(*(x for a in self.f0 for x in a))
        self.buf=(C.c_double*n)()
        self.tmp=(C.c_double*n)()

    def valid(self,X,b,c,positive):
        if len(X)!=self.n or min(X)<=0 or X[self.anchor]!=Q:return False
        t=(0,b,c)
        for i,row in enumerate(self.angles):
            if i==self.anchor:continue
            p=(1,1); q=(0,0)
            for term in row:
                kind,j=term[:2]
                if kind=='W':
                    r=s=X[i]; u=v=X[j]
                elif kind=='C':
                    r=s=T*T-t[j]*t[j]; u=v=2*T*t[j]
                else:
                    k=term[2]
                    h=isqrt(X[i]**2+X[j]**2+X[k]**2)
                    r=X[i]*h; s=r+X[i]; u=v=X[j]*X[k]
                p,q=norm_product(p,q,r,s,u,v)
                if positive and q[0]<0:return False
                if not positive and q[1]<0:break
            if positive and q[0]<=0:return False
            if not positive and q[1]>=0:return False
        return True

    def approx(self,b,c,sign):
        ok=lib.guess(self.n,len(self.f),self.native,self.anchor,b/T,c/T,sign,0,self.tmp,self.buf)
        if ok: return None
        xs=tuple(round(x*Q) for x in self.buf)
        if self.valid(xs,b,c,sign>0):return xs

    def lower_scale_sq(self,X,Y,t):
        # R / (1/Q^2) lower bound, using weighted side lengths and the foot identity.
        R=max(X)**2
        lo=[sum(X[i]*X[j] for i,j in links) for links in self.links]
        hi=[sum(Y[i]*Y[j] for i,j in links) for links in self.links]
        for v,x in enumerate(t):
            if x>0:
                d=max(0,lo[v-1]+lo[v-2]-hi[v])
                R=max(R,X[self.corner[v]]**2+(T*T-x*x)*d//(2*T*x))
        return R

