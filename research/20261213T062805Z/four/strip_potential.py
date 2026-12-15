import sys
sys.path.insert(0,'../profile')
from curve import *
def solve(kappa=.01,n=24,k=96,margin=.005,wall=True):
 z=np.arange(k+1)/k
 Y=(2*z-(3-kappa)*z*z)/(1-kappa)
 T=evals(z,bezier(n)[1])[:,-n-1:]
 A=6*z[:,None]*T
 rows=[-np.eye(n+1), np.arange(0,n)[:,None]*np.eye(n+1)[1:] - np.arange(1,n+1)[:,None]*np.eye(n+1)[:-1]]
 rhs=[np.zeros(n+1), np.zeros(n)]
 def add(mat,con):
  rows.append(mat);rhs.append(con)
 idx,Z,gap,W,V=grid(k)
 def cut(mask):
  K=idx[:,mask]
  M=(W[:,mask,None]*A[K]-V[:,mask,None]*T[K]).sum(0)
  add(M,gap[mask]-(W[:,mask]*Y[K]).sum(0)-margin)
 cut(np.where(np.all(idx%max(1,k//12)==0,axis=0))[0])
 for it in range(100):
  R=linprog(np.ones(n+1),A_ub=np.vstack(rows),b_ub=np.hstack(rhs),bounds=(0,3),method='highs',options={'threads':1})
  if not R.success:print(R.message);return
  q=R.x; w=T@q;a=Y+A@q
  err=(W*a[idx]-V*w[idx]).sum(0)-gap+margin
  if it%5==0:print(it,err.max(),idx[:,np.argmax(err)]/k,flush=True)
  if err.max()<1e-6:break
  ma=np.full(k+1,-1.)
  np.maximum.at(ma,idx[0],err)
  cut(np.where((err==ma[idx[0]])&(err>1e-6))[0])
 print('kappa',kappa,'margin',margin,'obj',R.fun,'err',err.max(),'itr',it,flush=True)
 print(np.round(q,6))
 np.savetxt(f'strip_{n}.dat',np.round(q*10**9),fmt='%d')
 return q
if __name__=='__main__':
 solve(float(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),float(sys.argv[4]))
