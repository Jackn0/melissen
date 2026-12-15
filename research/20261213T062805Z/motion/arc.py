import numpy as np
from scipy.optimize import differential_evolution
u=np.linspace(1e-6,np.pi-1e-6,10000)
v=(u/np.sin(u)**2-1/np.tan(u))/2
w=(u/np.sin(u))**2
def score(t,pr=False):
 r=np.array([1.,t[0]**2+1e-12,(t[0]*t[1])**2+1e-12])
 # independently optimal phase
 y=t[2:]
 phi=y[:3]/np.sqrt(r);Theta=y[3]/np.sqrt(r.sum())
 q=phi*r
 h=np.sqrt(np.prod(r)/r.sum())
 d=r+np.roll(r,-1)
 x=q+np.roll(q,-1)
 z=q-np.roll(q,-1)
 y=d*Theta+h*(phi-np.roll(phi,-1))
 b=x*x+y*y
 a=np.divide(abs(y*z),b,out=np.zeros(3),where=b>0)
 f=np.interp(a,v,w)
 F=(b/d*f).sum()/(2*(r*(phi**2+Theta**2)).sum())
 if pr: print('r',r,'phi',phi,'Th',Theta,'q',q,'y',y,'energy',b/d,'rat',a,'len2/d',b/d*f,'F',F)
 return -F
if __name__=='__main__':
 for i in range(5):
  res=differential_evolution(score,[(0,1)]*2+[(-1,1)]*4,tol=1e-7,seed=i)
  print(res.fun,res.x)
  score(res.x,True)

