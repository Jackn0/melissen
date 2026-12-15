"""Numerical separation for the two-disk radial-kernel test."""
import numpy as np
from scipy.optimize import linprog
from scipy.special import roots_legendre
def lp(s,N=4,n=27,J=8):
 q=2.**(1/N)
 a=np.arange(-8*N,4*N+1)/N
 z=2**a
 y0=np.geomspace(2.**-13,1,n)
 t0=np.r_[0,np.geomspace(2.**-14,6,n)]
 Y,T=np.meshgrid(y0,t0)
 Y=Y.ravel()[:,None,None]
 T=T.ravel()[:,None,None]
 z0,w0=roots_legendre(J)
 b0=np.r_[0,z];b1=np.r_[z,2.**20]
 p=np.where(b0<1,s-1,s-2)
 def f(Y,T):
  l=np.maximum(T,b0[None,:,None]);r=np.minimum(T+2*Y,b1[None,:,None])
  r=np.maximum(r,l)
  P=p[None,:,None]
  x1=l**P;x2=r**P
  z=(x1+x2)/2+(x2-x1)/2*z0
  u=z**(1/P)
  # angle for other disk seen at radius 1+u
  sin2=(u-T)*(2*Y+T-u)/(4*(1+Y+T)*(1+u))
  g=2*np.arcsin(np.sqrt(np.clip(sin2,0,1)))
  weight=((x2-x1)/2/(b1**p-b0**p)[None,:,None])
  return ((weight*g)@w0)
 A=f(Y,T)+Y[:,0,:]**s*f(1/Y,T/Y)
 A=A/np.maximum(A.max(axis=1),1e-100)[:,None]
 # normalize signed L1 mass
 M=A.shape[1]
 B=np.vstack((np.hstack((-A,A)),np.ones(2*M)))
 c=np.r_[np.ones(M),-np.ones(M)]
 r=linprog(c,A_ub=B,b_ub=np.r_[np.zeros(len(A)),1],bounds=(0,None))
 v=r.x[:M]-r.x[M:]
 print(s,N,n,'loss',r.fun,'pos',sum(v[v>0]),'neg',sum(v[v<0]),'support',np.count_nonzero(v))
 if r.fun<-.01:
  print(np.round(np.stack((b0,v)).T,3))
 return r.fun,v
if __name__=='__main__':
 for s in [1.1,1.15,1.2,1.25,1.3,1.305,1.35]:
  lp(s,4,57)
