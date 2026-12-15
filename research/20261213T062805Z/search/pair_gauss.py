"""Add noncontact Gaussian cone inequalities."""
import numpy as np
from scipy.optimize import linprog
from pair_sdp import grid,pair
from math import pi
def gh(q):
 return sum((2*pi*n*n*q-1)*np.exp(-pi*n*n*q) for n in range(1,4))
def cap(y,t,cut):
 a=cut[:,None];y=y[None,:];t=t[None,:]
 ok=(y>=a)&(t<2*a)
 q=(1+(1+t)/y)/np.maximum(1-t/(2*a),1e-12)
 return (gh(q)*ok).T
def run(s,N=4,n=52):
 y,t=grid(n)
 A=pair(s,y,t,N)
 cut=2.**np.arange(-6.,4.,.25)
 G=cap(y,t,cut)+y[:,None]**s*cap(1/y,t/y,cut)
 scale=A.max(axis=1)
 A=A/scale[:,None];G=G/scale[:,None]
 M=A.shape[1]
 K=np.hstack((-A,A,-G))
 c=np.r_[np.ones(M),-np.ones(M),.5*np.ones(len(cut))]
 B=np.vstack((K,np.ones(len(c))))
 r=linprog(c,A_ub=B,b_ub=np.r_[np.zeros(len(A)),1],bounds=(0,None))
 print('gauss',s,N,n,'loss %.9g'%(r.fun),'weights',[(a,round(z,4)) for a,z in zip(cut,r.x[2*M:]) if z>1e-8])
 return r.fun
if __name__=='__main__':
 for s in [1.28,1.29,1.3,1.305]:run(s)
