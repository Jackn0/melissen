import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import math,sys
def bezier(n):
 # cubic Hermite and linear, independent slope
 m=n+1; E=np.eye(6*m)
 A=E[:m]; D=E[m:2*m]; T=E[2*m:3*m];O=E[3*m:4*m];G=E[4*m:5*m];Y=E[5*m:]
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
 v=np.array([O[:-1],O[1:]-O[:-1],O[:-1]*0,O[:-1]*0])
 g=np.array([G[:-1],G[1:]-G[:-1],G[:-1]*0,G[:-1]*0])
 return p,u,v,g,cp,F,L,np.array([Y[:-1],Y[1:]-Y[:-1],Y[:-1]*0,Y[:-1]*0])
def evals(z,p):
 n=p.shape[1];a=z*n;i=np.minimum(a.astype(int),n-1);r=(a-i)[:,None]
 return p[0,i]+r*(p[1,i]+r*(p[2,i]+r*p[3,i]))
def grid(k):
 i,j,l=np.where((np.arange(k+1)[:,None,None]>=np.arange(k+1)[None,:,None])&(np.arange(k+1)[None,:,None]>=np.arange(k+1)[None,None,:])&(np.arange(k+1)[:,None,None]>0))
 r=j/i;s=np.divide(l,j,out=np.zeros_like(r),where=j>0)
 U=np.sqrt(1+s*s+r*r*s*s)
 z=i/k; y=j/k;x=l/k
 a=np.arctan2(1,r*U)*r*U;b=r/U;c=r*s*s/U
 def B(t):
  q=t*t;return np.divide(t-np.arctan(t),t*q,out=1/3-q/5,where=q>1e-10)
 val=B(b);val2=B(c)
 gap=1-a+(val+s*s*val2)/U**2
 mat=np.array([a,1-val*b*b,1-val2*c*c])
 ab=r*r*U/(1+r*r)
 ac=r*r*U/(1+r*r*s*s)
 bc=U/(1+s*s)
 Z=3*r-6*r/np.pi*np.array([np.arctan2(1,r*U),np.arctan(b),np.arctan(c)])-np.array([ab+ac,ab+bc,ac+bc])
 Z*=math.pi*z**4*U
 safe=np.maximum(r,1e-8)
 ss=np.maximum(s,1e-8)
 a1=1+r*r; a2=1+1/safe**2; a3=1+(r*s)**2; a4=1+1/(safe*ss)**2; a5=1+s*s; a6=1+1/ss**2
 def phi(v):return (2*np.pi*v-1)*np.exp(-np.pi*v)
 def h(v):return phi(v)+phi(4*v)+phi(9*v)
 def hf(u,v):
  c=np.sqrt(np.maximum(u*v-1,0))
  return .5*(h(u)+h(v))+phi(u+v+2*c)+phi(u+v*4+4*c)+phi(u*4+v+4*c)
 Bp=np.array([hf(a1,a3),.5*(h(a2)+h(a5)),.5*(h(a4)+h(a6))])
 ang=np.array([np.arctan2(1,r*U),np.arctan(b),np.arctan(c)])
 GB=(.5*ang-np.pi*Bp)*z**4*U*r
 return np.array([i,j,l]),z,gap,Z,GB,z**2*mat,math.pi*z**3*U*np.array([2*r,np.ones_like(r),np.zeros_like(r)])
def solve(b=.545,n=16,k=100,tol=1e-7,margin=.005):
 d=(1+b)/2;v=2/d-2
 p,t,o,g,cp,F,L,y=bezier(n);m=p.shape[2]
 u,w=np.polynomial.legendre.leggauss(160)
 obj=w@evals(((u+1)*.5)**(1/v),p)/(2*(1-d))
 rows=[];rhs=[]
 def add(mat,con):
  a=mat.reshape(-1,m)
  rows.extend(a);rhs.extend(np.broadcast_to(con,len(a)))
 add(-L,-.0001)
 z=np.arange(k+1)/k;P=evals(z,p);T=evals(z,t);O=evals(z,o);G=evals(z,g)
 add(-evals(np.linspace(0,1,n+1),g),0);add(evals(np.linspace(0,1,n+1),g),0)
 add(-evals(np.linspace(0,1,n+1),o),-.00001);add(-evals(np.linspace(0,1,n+1),t),-.00001)
 Y=evals(z,y)
 add(-Y,0)
 A=P+6*z[:,None]*T
 add(-P[0],-.5)
 add(P[0],2)
 add(P[1:]-P[:-1],5/n)
 add(P[:-1]-P[1:],5/n)
 add(O[1:]-O[:-1],2/n)
 add(O[:-1]-O[1:],2/n)
 add(-P[-1],.99)
 idx,Z,gap,Q,BG,W,V=grid(k)
 TT=math.pi*Z**4*(idx[1]/idx[0])*np.sqrt(1+np.divide(idx[2],idx[1],out=np.zeros_like(Z),where=idx[1]>0)**2+(idx[2]/idx[0])**2)
 ang=W*(idx/k)**2
 def f(u):
   return 1+(u-2/np.sqrt(3)*(np.arctan((2*u-1)/np.sqrt(3))+np.pi/6))/(2*np.pi/(3*np.sqrt(3))-1)
 AC=f(idx[2]/idx[0]); AB=f(idx[1]/idx[0]); BC=f(np.divide(idx[2],idx[1],out=np.zeros_like(Z),where=idx[1]>0))
 Yp=2*ang-TT*.5*np.array([AC+AB+.60*np.maximum(0,1-AC-AB),BC,0*BC])
 I=idx[0]
 def cut(mask):
  K=idx[:,mask]
  M=(W[:,mask,None]*A[K]-V[:,mask,None]*T[K]+Q[:,mask,None]*O[K]+BG[:,mask,None]*G[K]+Yp[:,mask,None]*Y[K]).sum(0)
  add(M,gap[mask]-margin)
 cut(np.where(np.all(idx%max(1,k//12)==0,axis=0))[0])
 for it in range(150):
  R=linprog(-obj,A_ub=csr_matrix(np.asarray(rows)),b_ub=rhs,bounds=(-16,16),method='highs',options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
  if not R.success:
   print(R.message);return
  q=R.x;a=A@q;u=P@q;w=T@q;val=O@q
  err=(W*a[idx]-V*w[idx]+Q*val[idx]+BG*(G@q)[idx]+Yp*(Y@q)[idx]).sum(0)-gap+margin
  if it%5==0:print(it,round(-R.fun*b,7),err.max(),len(rows),flush=True)
  if err.max()<tol:break
  ma=np.full(k+1,-1.)
  np.maximum.at(ma,I,err)
  cut(np.where((err==ma[I])&(err>tol))[0])
 print('b',b,'obj',-R.fun,'need',1/b,'achieve',-R.fun*b,'a0',a[0],'err',err.max(),'itr',it,flush=True)
 print('coeff')
 print(np.round(q.reshape(6,n+1),6))
 np.savetxt('dcd_%d_%d_%d.dat'%(round(10000*b),n,round(margin*10000)),np.round(q.reshape(6,n+1)*10**9),fmt='%d')
 return q
if __name__=='__main__':
 solve(float(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),margin=float(sys.argv[4]))

