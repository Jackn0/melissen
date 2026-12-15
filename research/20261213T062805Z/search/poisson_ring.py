"""Exploratory anti-pair lattice compatibility."""
import numpy as np
import scipy.special as sp
from math import pi
def ep(x,y,s):
 u,v=x[None,:],y[None,:]
 k=s[:,None]
 c=np.exp(.5*np.log(pi)+sp.gammaln(k-.5)-sp.gammaln(k))*sp.zeta(2*k-1)/sp.zeta(2*k)
 b=4*np.exp(np.log(pi)*k-sp.gammaln(k))*v**.5/sp.zeta(2*k)
 f=v**k+c*v**(1-k)
 for i in range(1,22):
  n=i*1.
  d=sum(j**(1-2*k) for j in range(1,i+1) if i%j==0)
  f+=b*n**(k-.5)*d*sp.kv(k-.5,2*pi*n*v)*np.cos(2*pi*n*u)
 return f
def ring(x,y,s,T,I=10,N=22):
 E=ep(x,y,s+np.arange(I))
 M,L=np.meshgrid(np.arange(-N,N+1),np.arange(N+1))
 flag=(np.gcd(M,L)==1)&((L>0)|(M==1))
 m,n=M[flag,None],L[flag,None]
 G=np.zeros((T,len(x)))
 cs=np.zeros((T,I))
 for j in range(T):
  c0=np.polynomial.Chebyshev.basis(2*j+1).convert(kind=np.polynomial.Polynomial)(np.polynomial.Polynomial([1,-2])).coef
  cs[j,:min(len(c0),I)]=c0[:I]
 step=32
 for k in range(0,len(x),step):
  xx=x[None,k:k+step];yy=y[None,k:k+step]
  q=(m+n*xx)**2/yy+n*n*yy
  z=np.arccos(np.clip(1-2/q,-1,1))
  f=q**-s
  # leading powers subtracted by analytically summing the low-order tail
  for j in range(T):G[j,k:k+step]=(f*np.cos((2*j+1)*z)).sum(axis=0)
  for i in range(I):
   E[i,k:k+step]-=f.sum(axis=0)
   f=f/q
 return (G+cs@E).T
def least(n=13):
 x,y=np.meshgrid(np.linspace(0,.5,n),np.linspace(0,1,n))
 x=x.ravel();y=1-y.ravel()*(1-np.sqrt(1-x*x))
 print(len(x))
 for s in [2.,1.5,1.31]:
  G=ring(x,y,s,18,3,54)
  for t in [4,6,8,10,14,17]:
   b=-np.ones(len(x))
   c=np.linalg.lstsq(G[:,:t],b,rcond=1e-12)[0]
   err=G[:,:t]@c-b
   p=np.sum(c)
   print(s,t,'%.3g %.3g %.6g'%(max(np.abs(err)),np.linalg.norm(c),p),np.round(c[:5],6))
if __name__=='__main__':least()
