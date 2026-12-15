import numpy as np, sys
from scipy.optimize import linprog
from scipy import sparse
def optimize(b,n=50,tol=1e-8,show=True,extra=True,limit=False,harmonic=1,edge=0):
 d=(1+b)/2; v=2/d-2
 z=(np.arange(n+1)/n)**1.15
 m=n+1
 w=(z[1:]**v-z[:-1]**v)/(1-d)
 yy=(z[1:]**(v+1)-z[:-1]**(v+1))*v/(1+v)/(1-d)
 right=(yy-w*z[:-1])/np.diff(z)
 w=np.r_[w-right,0]+np.r_[0,right]
 rows=[];rh=[]
 def add(row,b=0):
  g=max(map(abs,row.values()));rows.append({i:x/g for i,x in row.items()});rh.append(b/g)
 # F(r)=H(z)r concave in r^2
 for i in range(2,n):
  a,g,c=i-1,i,i+1
  x=1/z[[a,g,c]]**2
  y=x*x
  h=(y[1]-y[2])/(y[0]-y[2])
  add({a:x[0]*h,c:x[2]*(1-h),g:-x[1]})
 add({n-1:-1/z[n-1]**2,n:1})
 for i in range(2,m):
  add({m+i:1/z[i],m+i-1:-1/z[i-1]})
 ii,jj,kk=np.where((z[:,None,None]>=z[None,:,None])&(z[None,:,None]>=z[None,None,:])&(z[None,:,None]>0))
 rad=np.stack([z[ii],z[jj],z[kk]],axis=1)
 X=rad**2
 H=1/np.sqrt(X[:,0]*X[:,1]+X[:,1]*X[:,2]+X[:,2]*X[:,0])
 if limit:
  sel=X.sum(1)+2/H>=1.
  X=X[sel];H=H[sel];ii=ii[sel];jj=jj[sel];kk=kk[sel];rad=rad[sel]
 Y=X*H[:,None];AA=np.arctan(Y)
 Z=3-6*AA/np.pi-1/(Y+np.roll(Y,1,axis=1))-1/(Y+np.roll(Y,2,axis=1))
 def periodic(s):
    h=s%1.
    return h*(1-h)*(1-2*h)
 def shift(u):
    v=np.clip(u-.5,-.5,.5)
    if edge==0:return v
    if edge==1:return v*abs(v)
    if edge==2:return np.sign(v)
    return np.minimum(u-.5,edge)
 Z1=shift(1/(Y+np.roll(Y,-1,axis=1)))
 Z2=shift(1/(Y+np.roll(Y,1,axis=1)))
 Z1[:,2]=Z2[:,0]
 Z1[:,0]=Z2[:,0]+Z1[:,0]
 Z1[:,2]=0
 W=H[:,None]*np.divide(AA,Y,out=np.ones_like(Y),where=Y>0)/np.pi
 G=np.divide(Y-AA,X*X,out=np.zeros_like(Y),where=X>0).sum(1)/np.pi
 V=6*W*rad
 V[:,0]-=2/z[ii];V[:,1]-=1/z[jj]
 idx=np.stack([ii,jj,kk],axis=1)
 def append(q):
  row={}
  for k,j in enumerate(idx[q]):
   row[j]=row.get(j,0)+W[q,k]
   row[2*m+j]=row.get(2*m+j,0)+Z[q,k]
   row[3*m+j]=row.get(3*m+j,0)+Z1[q,k]
   row[m+j]=row.get(m+j,0)+V[q,k]
  add(row,G[q])
 for i in range(1,m):
  for j in (i,1):
   for q in np.where((ii==i)&(jj==j)&((kk==j)|(kk==0)))[0]:
    append(q)
 for it in range(75):
  I=[];J=[];L=[]
  for i,r in enumerate(rows):
   for j in r:
    I.append(i);J.append(j);L.append(r[j])
  R=linprog(np.r_[-w,np.zeros(3*m)],A_ub=sparse.coo_matrix((L,(I,J)),shape=(len(rh),m*4)),b_ub=rh,bounds=[(-10,10)]*m+[(0,10)]*m+[(0,10 if extra else 0)]*m+[(0,10)]*m,method='highs',options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
  if not R.success:print(R.message);break
  a=R.x[:m];t=R.x[m:2*m];qv=R.x[2*m:3*m];sv=R.x[3*m:]; lam=a+6*z*t
  err=((W*a[idx]+V*t[idx]+Z*qv[idx]+Z1*sv[idx]).sum(1)-G)/H
  if err.max()<tol:break
  for i in range(1,m):
   for ids in (ii,jj):
    mask=np.where(ids==i)[0]
    if not len(mask):continue
    q=mask[err[mask].argmax()]
    if err[q]>tol:append(q)
 print('b',b,'obj',-R.fun,'need',1/b,'achieve',-R.fun*b,'a0',a[0],'err',err.max(),'itr',it,flush=True)
 if show:
  for i in range(1,m,max(n//20,1)):
   mask=np.where(ii==i)[0];q=mask[err[mask].argmax()]
   print('%6.3f %8.5f %8.5f %8.5f %8.5f %8.5f %6.3f %6.3f'%(z[i],a[i],lam[i],t[i],qv[i],sv[i],z[jj[q]],z[kk[q]]))
 return z,a,lam,t,qv
if __name__=='__main__':
 for b in map(float,sys.argv[1:]):
  for h in (0,1,2,5):
    optimize(b,n=42,edge=h,show=h==0)
