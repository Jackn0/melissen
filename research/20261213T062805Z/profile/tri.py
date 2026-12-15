from fit import *
def triopt(b,n=40,tol=1e-6,show=True):
 d=(1+b)/2; v=2/d-2
 z=(np.arange(n+1)/n)**1.1
 m=n+1; T=2*m
 w=(z[1:]**v-z[:-1]**v)/(1-d)
 yy=(z[1:]**(v+1)-z[:-1]**(v+1))*v/(v+1)/(1-d)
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
 for i in range(m):
  add({i:-3,T+i:6*z[i],m+i:1})
  if i>=2:add({T+i:1/z[i],T+i-1:-1/z[i-1]})
 def cut(i,j,k,A):
  row={T+i:-2/z[i]}
  row[T+j]=row.get(T+j,0)-1/z[j]
  b=0
  for x,y in ((i,j),(i,k),(j,k)):
   g=np.hypot(z[x],z[y]); l=A[x]+A[y]
   q=1.5*np.sqrt(l)/g
   row[x]=row.get(x,0)+q
   row[y]=row.get(y,0)+q
   b+=q*l/3
  add(row,b)
 A=np.full(m,.1)
 for i in range(1,m):
  cut(i,i,i,A);cut(i,i,0,A);cut(i,1,0,A)
  for b1 in (.01,.1,.3):
   add({i:1.5*np.sqrt(b1),T+i:-1},.5*b1**1.5)
 idx,jdx,kdx=np.where((z[:,None,None]>=z[None,:,None])&(z[None,:,None]>=z[None,None,:])&(z[None,:,None]>0))
 norm=1/(2/z[idx]+1/z[jdx])
 mat=np.hypot(z[:,None],z);mat[0,0]=1
 for it in range(100):
  I=[];J=[];L=[]
  for i,r in enumerate(rows):
   for j in r:
    I.append(i);J.append(j);L.append(r[j])
  R=linprog(np.r_[np.zeros(m),-w,np.zeros(m)],A_ub=sparse.coo_matrix((L,(I,J)),shape=(len(rh),m*3)),b_ub=rh,bounds=[(0,6)]*m+[(None,30)]*m+[(0,30)]*m,method='highs')
  if not R.success:print(R.message);break
  a=R.x[:m];H=R.x[m:2*m];t=R.x[T:]
  g=(a[:,None]+a)**1.5/mat
  err=(g[idx,jdx]+g[idx,kdx]+g[jdx,kdx]-2*t[idx]/z[idx]-t[jdx]/z[jdx])*norm
  werr=a**1.5-t; werr[0]=0
  if max(err.max(),werr.max())<tol:break
  for i in range(1,m):
   if werr[i]>tol:add({i:1.5*np.sqrt(a[i]),T+i:-1},.5*a[i]**1.5)
   mask=np.where(idx==i)[0]
   q=mask[err[mask].argmax()]
   if err[q]>tol:cut(idx[q],jdx[q],kdx[q],a)
   mask=np.where(jdx==i)[0]
   q=mask[err[mask].argmax()]
   if err[q]>tol:cut(idx[q],jdx[q],kdx[q],a)
 print('b',b,'obj',-R.fun,'need',3/np.pi**2/b,'achieve',-R.fun*np.pi**2*b/3,'a0',a[0],'err',err.max(),'itr',it,flush=True)
 if show:
  for i in range(1,m,max(n//20,1)):
   mask=np.where(idx==i)[0];q=mask[err[mask].argmax()]
   print('%6.3f %8.5f %8.5f %8.5f %6.3f %6.3f'%(z[i],a[i],H[i],t[i],z[jdx[q]],z[kdx[q]]))
 return z,a,H,t
if __name__=='__main__':
 for b in map(float,sys.argv[1:]):
  triopt(b)

