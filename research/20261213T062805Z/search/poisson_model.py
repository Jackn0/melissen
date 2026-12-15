"""Floating-point compatibility experiments only."""
import numpy as np
import scipy.special as sp
from math import pi
def lag(r,N):
 q=np.minimum(2*pi*r*r,1000)
 n=np.arange(1,N*2,2)
 return np.exp(-q[...,None]/2)*sp.eval_laguerre(n,q[...,None])
def rat(r,s,h):
 y=r[...,None,None]
 a=np.asarray(s)[...,None]
 b=np.asarray(h)
 return ((y*y+b*b)**-a-2*pi*(pi*y/b)**(a-1)*sp.kv(a-1,2*pi*y*b)/sp.gamma(a)).reshape(r.shape+(-1,))
def matrix(r,s,M,N,h):
 y=np.arange(1,30)[None,:]*r[:,None]
 g=lag(y,N).sum(axis=1)
 t=rat(y,s+np.arange(M),h).sum(axis=1)
 tail=np.zeros_like(t)
 for j in range(12):
  a=s+np.arange(M)[:,None]
  val=(-1)**j*sp.binom(a+j-1,j)*h**(2*j)*sp.zeta(2*(a+j),30)
  tail+=((r[:,None,None]**(-2*(a+j)))*val).reshape(t.shape)
 return np.hstack((g,t+tail))
def run(s,M,N,h=np.array([1.]),KK=137):
 a=s+np.arange(M)[:,None]
 p0=np.hstack((np.ones(N),((h*h)**-a-pi*(h*h)**(1-a)/(a-1)).ravel()))
 x=.00002+np.linspace(0,1,KK)**2
 pos=matrix(np.sqrt(1+1/x),s,M,N,h)
 neg=matrix(np.sqrt(1+x),s,M,N,h)
 A=pos/x[:,None]**s+neg
 T=np.vstack((A,p0))
 b=np.eye(1,len(T),len(T)-1).ravel()*2
 for tol in [1e-8,1e-10,1e-12,1e-14]:
  coef=np.linalg.lstsq(T,b,rcond=tol)[0]
  err=max(abs(T@coef-b));bound=np.linalg.norm(coef,ord=1)
  p=neg@coef
  print(s,M,N,tol,'err %.3g weights %.3g'%(err,bound),'P',np.round(p[[0,30,50,70,90,110,-1]],7))
if __name__=='__main__':
 for s in [2,1.5,1.31]:
  for n in [3,8,16,24]:
   run(s,n,n)
