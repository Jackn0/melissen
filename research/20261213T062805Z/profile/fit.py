import numpy as np, sys
from scipy.optimize import linprog
from scipy import sparse
def optimize(b,n=80,tol=1e-6,show=True):
 d=(1+b)/2; v=2/d-2
 # use a small positive floor, zero end separately
 z=(np.arange(n+1)/n)**1.5; m=n+1
 w=(z[1:]**v-z[:-1]**v)/(1-d)
 # integral linear hat weights
 yy=(z[1:]**(v+1)-z[:-1]**(v+1))*v/(1+v)/(1-d)
 right=(yy-w*z[:-1])/np.diff(z)
 w=np.r_[w-right,0]+np.r_[0,right]
 rows=[];rh=[]
 def add(row,b=0):
  v=max(map(abs,row.values()));rows.append({i:x/v for i,x in row.items()});rh.append(b/v)
 # F(r)=H(z)r concave in r^2
 for i in range(2,n):
  a,g,c=i-1,i,i+1
  x=1/z[[a,g,c]]**2
  y=x*x
  h=(y[1]-y[2])/(y[0]-y[2])
  add({m+a:x[0]*h,m+c:x[2]*(1-h),m+g:-x[1]})
 add({m+n-1:-1/z[n-1]**2,m+n:1})
 U=np.divide(z[:,None]**2,np.hypot(z[:,None],z[None,:]),out=np.zeros((m,m)),where=z[:,None]+z[None,:]>0)
 def cut(i,j,w):
  # H <= 3a - 6U * (a+b)^1.5
  s=U[i,j]
  g=9*s*np.sqrt(w)
  row={m+i:1,i:g-3}
  row[j]=row.get(j,0)+g
  add(row,3*s*w**1.5)
 for i in range(m):
  if i==0:
   add({m:1,0:-3})
  else:
   cut(i,0,.5)
   cut(i,i,.1)
 for it in range(80):
  I=[];J=[];T=[]
  for i,r in enumerate(rows):
   for j in r:
    I.append(i);J.append(j);T.append(r[j])
  R=linprog(np.r_[np.zeros(m),-w],A_ub=sparse.coo_matrix((T,(I,J)),shape=(len(rh),m*2)),b_ub=rh,bounds=[(0,6)]*m+[(None,30)]*m,method='highs')
  if not R.success:
   print(R.message);break
  a=R.x[:m];H=R.x[m:]
  t=a[:,None]+a
  err=H[:,None]-3*a[:,None]+6*U*t**1.5
  if err.max()<tol:break
  for i in np.where(err.max(1)>tol)[0]:
   j=err[i].argmax()
   cut(i,j,t[i,j])
 print('b',b,'obj',-R.fun,'need',3/np.pi**2/b,'achieve',-R.fun*np.pi**2*b/3,'a0',a[0],'err',err.max(),'itr',it,flush=True)
 if show:
  for i in range(0,m,max(n//20,1)):
   print('%6.3f %8.5f %8.5f %5.3f'%(z[i],a[i],H[i],z[err[i].argmax()]))
 return z,a,H
if __name__=='__main__':
 for b in map(float,sys.argv[1:]):
  optimize(b)

