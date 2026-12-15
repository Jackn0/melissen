import numpy as np
from scipy.optimize import differential_evolution,minimize
s=np.geomspace(1e-4,50,240);x=s[:,None];y=s[None,:]
def penalty(v,X=x,Y=y):
    a,b=v[:2]
    def d(x):return a*x/(1+b*x)
    eta=np.min((1+3*d(X)/X**2)**2*(X**2+Y**2)/(4/3+d(X)+d(Y))**3)
    return -eta
m=differential_evolution(penalty,[(.25,.6),(.05,.4)],tol=1e-10)
print(m.x,m.fun)
for a,b in [m.x,[.46,.175],[.465,.17]]:
    print(a,b,penalty([a,b]))
    for u in [.1,.3,1,1.4,1.6]:
      r=minimize(lambda v: -penalty([a,b],v[0],v[1]),[u,.4*u],bounds=[(1e-8,50)]*2)
      print(r.x,r.fun)
