import numpy as np
from scipy.special import gamma,kv
from math import pi
d=1.3056867281
def moments(name='hp_mass.dat'):
 a=np.loadtxt(name)
 return np.r_[a[:,0],-a[:,0]],np.r_[a[:,1:],a[:,1:]]/2
def S(q,w,M):
 u=np.sqrt(q)
 m=pi*np.arange(1,M+1)
 arg=m[:,None]*u
 ans=np.zeros((3,M+1))
 for l in range(3):
    h=d+l-.5
    ans[l,0]=gamma(h)*np.sum(q**(-h)*w[:,0])
    ans[l,1:]=4*np.sum((m[:,None]/(2*u))**h*kv(h,arg)*w[:,1:M+1].T,axis=1)
    ans[l]*=np.sqrt(pi)/2/gamma(d+l)
 return ans
def coeff(x,z,U,W,M=5):
 r=x-U
 q=r*r+z*z
 m=pi*np.arange(1,M+1)
 arg=m[:,None]*np.sqrt(q)
 ns=[]
 for l in range(3):
    h=d+l-.5
    term=np.r_[gamma(h)*(q**(-h))[None,:]*W[:,0],4*(m[:,None]/(2*np.sqrt(q)))**h*kv(h,arg)*W[:,1:M+1].T]
    ns.append(z**d*np.sqrt(pi)/2/gamma(d+l)*term)
 S,T,H=ns
 X=-2*d*T*r
 Z=d/z*S-2*d*z*T
 XX=4*d*(d+1)*H*r*r-2*d*T
 XZ=4*d*(d+1)*z*r*H-2*d*d/z*r*T
 ZZ=4*d*(d+1)*z*z*H-2*d*(2*d+1)*T+d*(d-1)/z**2*S
 return np.array([(a.sum(1)) for a in (S,X,Z,XX,XZ,ZZ)])
def jet(x,y,z,A):
 m=pi*np.arange(A.shape[1])
 if y==0:
    E=-m*m/2;L=m**4/12
 else:
    E=-(m/(2*y))*np.sin(m*y)
    L=m/(4*y**3)*(np.sin(m*y)-m*y*np.cos(m*y))
 if y==1:E=E*0
 U,X,Z,XX,XZ,ZZ=A@np.cos(m*y)
 T,XT,ZT=A[:3]@E
 TT=A[0]@L
 c=(x*x+y*y+z*z-1)/(2*z)
 xa=z*(1-x)/2;xb=-z*(1+x)/2;xab=x*z*z/2
 za=zb=-z*z/2;zab=z**3/2
 ta=2*(c-z)*za-2*x*xa;tb=2*(c-z)*zb-2*x*xb;tc=2*z
 tab=2*(c-z)*zab-2*(za*zb+xa*xb+x*xab)
 tac=tbc=-z*z
 AB=XX*xa*xb+XZ*(xa*zb+xb*za)+ZZ*za*zb+X*xab+Z*zab
 ab=AB+XT*(xa*tb+xb*ta)+ZT*(za*tb+zb*ta)+TT*ta*tb+T*tab
 ac=XT*xa*tc+ZT*za*tc+TT*ta*tc+T*tac
 bc=XT*xb*tc+ZT*zb*tc+TT*tb*tc+T*tbc
 return np.array([U,T*tc,ab,ac,bc,TT*tc*tc,AB])
if __name__=='__main__':
 import sys
 u,w=moments(*sys.argv[1:2])
 print('columns u Fc Fab Fac Fbc Fcc F_ab(at fixed y)')
 for x,z in [(0,2),(0,1.5),(-1,2),(-1,4),(-2,1.8),(-3,.1),(-4,.2),(-5,1),(-7,2),(-1,10),(-1,25)]:
    A=coeff(x,z,u,w)
    for y in [0,.3,.6,.9,1]:
      if (1+x)**2+y*y+z*z<4-1e-10:continue
      print('%6.2f %5.2f %5.2f'%(x,y,z),' '.join('%+.5e'%a for a in jet(x,y,z,A)))
