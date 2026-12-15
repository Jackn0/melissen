from math import sqrt,atan,pi
from functools import lru_cache
from itertools import combinations_with_replacement
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import sys
def address(a,b,c,li):
 k=a+b+c+2*sqrt(a*b+b*c+c*a)
 if k>1:return
 li.append(1/k)
 address(a,b,k,li);address(a,c,k,li);address(b,c,k,li)
def H(x,y,z,t):
 # wall x=inf; z<=y<=x
 r=np.array([y,z] if x==0 else [x,y,z])
 h=sqrt(y*z if x==0 else x*y*z/(x+y+z))
 A=np.arctan(h/r)/pi
 S=h*r.sum();gap=S/pi-np.sum(A*r*r)
 li=[]
 address(0 if x==0 else 1/x,1/y,1/z,li)
 R=np.sort(np.square(li))
 n=np.searchsorted(R,t)
 value=np.r_[np.cumsum(R[::-1])[::-1],0][n]-(len(li)-n)*t
 return gap+t/2-value,A,S,h
def attempt(R,n=24,k=45,geometric=True,cut=None,angle=True,extra=2,track=False):
 li=[]
 address(0,1/R,1/R,li)
 p=np.unique(np.r_[1.,np.round(li,12),R])
 if k>1:p=np.unique(np.r_[p,np.geomspace(1,R,k)])
 p=p[(p>=1.)&(p<=R)]
 t=p*p
 M=R*(1-1/(2*R))**2
 r=np.r_[np.geomspace(1,M,n-1),R]
 B=H(0,R,R,t)[0]
 rows=[]
 for wall in [True,False]:
   for idx in combinations_with_replacement(range(n),2 if wall else 3):
     if idx[-2]>=n-1:continue
     z,y=r[list(idx[:2])]
     x=0 if wall else r[idx[-1]]
     if not wall and 4*x*y*z*R>(R*(x+y)-x*y)**2+1e-7:continue
     V,A,S,h=H(x,y,z,t)
     radii=np.array([y,z] if wall else [x,y,z])
     ia=list(idx[::-1])
     base=V-B*S/(2*R*R)-np.sum(A[:,None]*np.maximum(0,t[None,:]-radii[:,None]**2),axis=0)
     charge=S-(2*R*h if wall else 0)
     coeff=np.zeros(n)
     for j in range(len(ia)):coeff[ia[j]]+=A[j]
     if wall:
       coeff[ia[0]]-=.25;coeff[ia[1]]-=.25
       rows.append((idx,base,coeff,charge))
     else:
       for j in range(3):
          if idx[-1]==n-1 and j!=0:continue
          final=coeff.copy(); final[ia[j-2]]-=.25;final[ia[j-1]]-=.25
          rows.append((idx+(j,),base,final,charge))
 rows=np.array([[*base,*c,f] for _,base,c,f in rows],float)
 # coefficients normalized
 m=len(t)-1
 nV=m+n+2
 # base - gamma*future - shape*coeff - C*charge >= slack*base
 X=rows[:,1:]
 weights=np.maximum(1,np.abs(rows[:,0]))
 W=np.c_[X,np.ones(len(rows))]/weights[:,None]
 rhs=rows[:,0]/weights
 bounds=[(0,1) if geometric else (0,0)]*m+[(None,None) if angle else (0,0)]*n+[(None,None) if extra else (0,0),(None,None)]
 A=[np.r_[np.ones(m),np.zeros(n+2)]]
 b=[1]
 if cut is not None:
   A.append(np.r_[B[1:],np.zeros(n+2)])
   b.append(B[0]*(1+cut))
   A.append(-A[-1]);b.append(-B[0]*(1-cut))
 result=linprog(np.r_[np.zeros(nV-1),-1],A_ub=np.vstack([W,A]),b_ub=np.r_[rhs,b],bounds=bounds,method='highs')
 if not result.success: print('fail',R,result.message);return
 g=result.x[:m];val=(B[0]-B[1:]@g)/B[0]
 print('R',R,'n',n,'s',len(t),'optimal_slack %.5g relative_B %.4g gamma_sum %.4g area %.3g #nonzero=%d'%(result.x[-1],val,sum(g),result.x[-2],sum(g>1e-6)))
 if track:
   print('gamma',[(round(q,3),round(v,6)) for q,v in zip(p[1:],g) if v>1e-6][:40])
   print('potentials',np.round(result.x[m:-2],4))
   print('binding',[(*np.round(rows[i,:5],4),round(c,5)) for i,c in enumerate(result.ineqlin.marginals[:-len(A)]) if abs(c)>1e-5][:20])
 return result
if __name__=='__main__':
 for s in map(float,sys.argv[1:]):attempt(s)
