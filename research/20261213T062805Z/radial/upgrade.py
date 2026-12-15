import numpy as np
from scipy.optimize import linprog
p0,d,w0,o0,g0=np.loadtxt('../search/dg_5337_48_4.dat')*1e-9
z=np.arange(1,10001)/10000
j=np.minimum((z*48).astype(int),47);v=z*48-j
p=1/z**2
def evals(a):return a[j]+v*(a[j+1]-a[j])
P=p0[j]+v*(d[j]+v*(3*(p0[j+1]-p0[j])-2*d[j]-d[j+1]+v*(d[j]+d[j+1]+2*(p0[j]-p0[j+1]))))
W,O,G=map(evals,[w0,o0,g0])
L=P+6*z*W
pi=np.pi
def price(u):
 t=2*np.arctan(u)
 tau=2*u/(1-u*u)
 c=2*u/(1+u*u)
 psi=c+2*u-6*t/pi
 D=2*c+4/c-6
 h=lambda a:(2*pi*a-1)*np.exp(-pi*a)
 E=min(t/(2*pi),t/(2*pi)+.229-2*h(1/c)-h(2/u))
 C=min(.229,.90*(1/c-1))
 CI=.25-t/(2*pi)
 # terminal, full, incircle
 A=(p*(tau-t)-L*t)/pi+2*z*W-z*z*(psi*O+np.maximum(0.,E)*G)
 B=(p0[0]/pi)* tau-max((z*z*(D*O+C*G))[z<=u])/(1-u*u)
 # incircle extra beyond full
 BI=max((z*z*(max(-psi,0)*O+max(0,CI-C)*G))[z<=u])
 # wall shift term completed square relative B
 Bp=B-.15
 Ap=A.min()
 R=(2*o0[0]/2)
 # worst A p/B+B*(1-p/B)-2*o0[0]*(sqrt(B/p)-1)/B; allow p any
 x=np.clip(R*z*z/np.maximum(A-B+2*R*z*z,1e-20),0,1.)
 l=(x*x*A+B*(1-x*x)-2*R*z*z*x*(1-x)).min()
 return [t,tau,Ap,B,BI,l,l-BI]
if __name__=='__main__':
 a=np.array([price(u) for u in np.linspace(.001,.999,999)])
 t,y,A,B,I,l,Lm=a.T
 print('angle tan corner filled inc min both')
 print(np.round(a[::35],4))
 r=linprog([-1,0],np.array([y,t-pi/3]).T,Lm,bounds=(None,None))
 print(r.x)
 h= Lm-np.array([y,t-pi/3]).T@r.x
 print(a[np.argsort(h)[:6]])
 for i in np.linspace(1.1,1.5,5):
  m=(i-P)/(z*z);print(i,m.max(),i*i/(4*m.max()))

