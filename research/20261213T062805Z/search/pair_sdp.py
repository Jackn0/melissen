"""Exploratory positive definite pair constraints via LP column generation."""
import numpy as np
from scipy.optimize import linprog
from scipy.special import roots_legendre,j1
from scipy.sparse import csr_matrix
from math import pi

def grid(n=55):
 y0=np.geomspace(2.**-13,1,n)
 t0=np.r_[0,np.geomspace(2.**-14,28,n)]
 Y,T=np.meshgrid(y0,t0)
 return Y.ravel(),T.ravel()

def pair(s,Y,T,N=4,J=8):
 a=np.arange(-8*N,4*N+1)/N
 z=2**a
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
  sin2=(u-T)*(2*Y+T-u)/(4*(1+Y+T)*(1+u))
  g=2*np.arcsin(np.sqrt(np.clip(sin2,0,1)))
  weight=((x2-x1)/2/(b1**p-b0**p)[None,:,None])
  return ((weight*g)@w0)
 A=f(Y,T)+Y[:,0,:]**s*f(1/Y,T/Y)
 return A/pi

def psd(s,y,t,E):
 J=len(E)-1
 D=1+y+t
 # valid for a geometric basis
 dt=E[1]/E[0]
 p1=np.floor(np.log(y)/np.log(dt)+1e-10).astype(int)
 A=[];B=[];C=[]
 for v in (0,1):
  i=np.arange(J)[None,:]
  j=i+p1[:,None]+v
  rows,cols=np.nonzero((j>=0)&(j<J))
  i=cols;j=j[rows,cols]
  Y=y[rows];d=D[rows]
  lower=np.maximum(E[i],E[j]/Y)
  upper=np.minimum(E[i+1],E[j+1]/Y)
  lower=np.minimum(upper,lower)
  q=2/(E[i]*E[j]*(dt**2-1))
  R=Y**(1+s/2)*q*(upper*j1(upper*d)-lower*j1(lower*d))/d
  A.extend(rows);B.extend(i*J+j);C.extend(R)
 return csr_matrix((C,(A,B)),shape=(len(y),J*J))

def run(s,N=3,n=45,J=25,I=100):
 Y,T=grid(n)
 A=pair(s,Y,T,N)
 E=np.geomspace(1/16,32,J+1)
 R=psd(s,Y,T,E)
 scale=np.maximum(A.max(axis=1),1e-14)
 A=A/scale[:,None];R=R.multiply(1/scale[:,None]).tocsr()
 M=A.shape[1]
 Z=[]
 K=np.hstack((-A,A))
 for l in range(I):
  c=np.r_[np.ones(M),-np.ones(M),.5*np.ones(len(Z))]
  B=np.vstack((K,np.ones(len(c))))
  r=linprog(c,A_ub=B,b_ub=np.r_[np.zeros(len(A)),1],bounds=(0,None))
  if not r.success:print('problem',r.message);return
  p=-r.ineqlin.marginals[:-1]
  H=(R.T@p).reshape(J,J)
  w,V=np.linalg.eigh((H+H.T)/2)
  if l<3 or l%10==0:
   print('sdp',s,N,n,J,l,len(Z),'loss %.10g psd %.7g min %.7g'%(r.fun,sum(r.x[2*M:]),w[0]),flush=True)
  idx=np.nonzero(w+.5<r.fun-1e-7)[0]
  if len(idx)==0:
   print('done',l,r.fun,flush=True)
   break
  for i in idx:
   z=np.outer(V[:,i],V[:,i]).ravel()
   K=np.hstack((K,(R@z)[:,None]))
   Z.append(z)
 return r.fun
if __name__=='__main__':
 for s in [1.28,1.3,1.305]:
  run(s)
