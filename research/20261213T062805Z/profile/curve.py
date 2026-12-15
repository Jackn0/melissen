import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import math,sys
def bezier(n):
 # cubic Hermite and linear, independent slope
 m=n+1; E=np.eye(3*m)
 A=E[:m]; D=E[m:2*m]; T=E[2*m:]
 p=np.array([A[:-1],D[:-1],3*(A[1:]-A[:-1])-2*D[:-1]-D[1:],2*(A[:-1]-A[1:])+D[:-1]+D[1:]])
 u=np.array([T[:-1],T[1:]-T[:-1],T[:-1]*0,T[:-1]*0])
 def zd(p):
  f=np.arange(n)[:,None];a=np.array([0*p[1],p[1],2*p[2],3*p[3]])
  a[:-1]+=f*a[1:]
  return a
 # (zd)^2
 C=np.array([[math.comb(i,j)/math.comb(3,j) for j in range(4)] for i in range(4)])
 cp=np.einsum('ij,jkl->ikl',C,4*p-zd(zd(p)))
 F=np.einsum('ij,jkl->ikl',C,2*p-zd(p))
 L=np.einsum('ij,jkl->ikl',C,u-zd(u))
 return p,u,cp,F,L
def evals(z,p):
 n=p.shape[1];a=z*n;i=np.minimum(a.astype(int),n-1);r=(a-i)[:,None]
 return p[0,i]+r*(p[1,i]+r*(p[2,i]+r*p[3,i]))
def grid(k):
 i,j,l=np.where((np.arange(k+1)[:,None,None]>=np.arange(k+1)[None,:,None])&(np.arange(k+1)[None,:,None]>=np.arange(k+1)[None,None,:])&(np.arange(k+1)[:,None,None]>k*.30))
 r=j/i;s=np.divide(l,j,out=np.zeros_like(r),where=j>0)
 U=np.sqrt(1+s*s+r*r*s*s)
 z=i/k; y=j/k;x=l/k
 a=np.arctan2(1,r*U)*r*U;b=r/U;c=r*s*s/U
 def B(t):
  q=t*t;return np.divide(t-np.arctan(t),t*q,out=1/3-q/5,where=q>1e-10)
 val=B(b);val2=B(c)
 gap=1-a+(val+s*s*val2)/U**2
 mat=np.array([a,1-val*b*b,1-val2*c*c])
 return np.array([i,j,l]),z,gap,z**2*mat,math.pi*z**3*U*np.array([2*r,np.ones_like(r),np.zeros_like(r)])
def solve(b=.545,n=16,k=100,tol=1e-7,margin=.005):
 d=(1+b)/2;v=2/d-2
 p,t,cp,F,L=bezier(n);m=p.shape[2]
 u,w=np.polynomial.legendre.leggauss(160)
 obj=w@evals(((u+1)*.5)**(1/v),p)/(2*(1-d))
 rows=[];rhs=[]
 def add(mat,con):
  a=mat.reshape(-1,m)
  rows.extend(a);rhs.extend(np.broadcast_to(con,len(a)))
 add(-cp,-.0002);add(-F,-.0002);add(-L,-.0002)
 z=np.arange(k+1)/k;P=evals(z,p);T=evals(z,t)
 A=P+6*z[:,None]*T
 add(-P[0],-.5)
 add(-P[-1],.99)
 for x in np.arange(.25,1.81,.15):
  add(A[::4]*x-2*math.pi*T[::4],x**3/3-.002)
 idx,Z,gap,W,V=grid(k)
 I=idx[0]
 def cut(mask):
  K=idx[:,mask]
  M=(W[:,mask,None]*A[K]-V[:,mask,None]*T[K]).sum(0)
  add(M,gap[mask]-margin)
 cut(np.where(np.all(idx%max(1,k//12)==0,axis=0))[0])
 for it in range(120):
  R=linprog(-obj,A_ub=csr_matrix(np.asarray(rows)),b_ub=rhs,bounds=(-5,5),method='highs',options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
  if not R.success:
   print(R.message);return
  q=R.x;a=A@q;u=P@q;w=T@q
  err=(W*a[idx]-V*w[idx]).sum(0)-gap+margin
  x=np.sqrt(np.maximum(a,0))
  e=x*a-2*math.pi*w-x**3/3+.002
  if it%10==0:print(it,round(-R.fun*b,7),err.max(),e.max(),len(rows),flush=True)
  if err.max()<tol and e.max()<tol:break
  mask=e>tol
  if np.any(mask):add(A[mask]*x[mask,None]-2*math.pi*T[mask],x[mask]**3/3-.002)
  ma=np.full(k+1,-1.)
  np.maximum.at(ma,I,err)
  cut(np.where((err==ma[I])&(err>tol))[0])
 print('b',b,'obj',-R.fun,'need',1/b,'achieve',-R.fun*b,'a0',a[0],'err',err.max(),'itr',it,flush=True)
 print('coeff')
 print(np.round(q.reshape(3,n+1),6))
 np.savetxt('fit_%d_%d_%d.dat'%(round(1000*b),n,round(margin*10000)),np.round(q.reshape(3,n+1)*10**9),fmt='%d')
 return q
if __name__=='__main__':
 solve(float(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),margin=float(sys.argv[4]))

