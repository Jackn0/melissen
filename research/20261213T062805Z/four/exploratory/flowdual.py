import numpy as np
from scipy.optimize import linprog
def solve(lo=-7,hi=10,N=100):
 p=np.geomspace(np.exp(lo),np.exp(hi),N)
 e=.75; L=2*e/3+.30285343*p**(-1/3)
 act=np.zeros((0,N+1)); rhs=np.zeros(0)
 for k in range(50):
  A=p[:,None]*p/(p[:,None]+p)
  D=np.sqrt(A)*np.maximum(0,L[:,None]+L)**1.5-(3*p*L-e*(2*p-1))[:,None]
  if k and D.max()<1e-8:break
  X=np.arange(N);Y=np.argmax(D,axis=1)
  ids=D[X,Y]>-1e-4
  if not k:ids[:]=True
  X=X[ids];Y=Y[ids]
  b=np.maximum(0,L[X]+L[Y]);grad=1.5*np.sqrt(A[X,Y]*b)
  add=np.zeros((len(X),N+1)); i=np.arange(len(X))
  add[i,X]=grad-3*p[X];add[i,Y]+=grad;add[i,-1]=2*p[X]-1
  act=np.r_[act,add];rhs=np.r_[rhs,grad*b/3]
  res=linprog(np.r_[p*1e-10,-1],A_ub=act,b_ub=rhs,bounds=[(0,50)]*N+[(0,1)],method='highs',options={'primal_feasibility_tolerance':1e-9})
  if not res.success:print(res.message);break
  L=res.x[:-1];e=res.x[-1]
  keep=res.slack<1e-5
  act=act[keep];rhs=rhs[keep]
  print(k,e,D.max(),len(rhs))
 for x in range(0,N,3):
  print('p',round(p[x],4),'L',round(L[x],6),'d',round((L[x]-2*e/3)*p[x]**.3333,4),'q',round(p[np.argmax(D[x])],3),'D',D[x].max())
if __name__=='__main__':solve()
