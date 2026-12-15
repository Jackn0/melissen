from hp_test import *
def run(U,W,name):
 rng=np.random.default_rng(101)
 Rmax=np.full(5,-1e100);arg=[None]*5; n=0
 for i in range(2600):
    if i<1600:
      x=-rng.uniform(0.,4)
      z=np.sqrt(max(3-(x+1)**2,0))+rng.uniform(0,1)**3*3+1e-6
    elif i<2000:
      x=-1-rng.uniform(1.73,2.15)
      z=np.sqrt(max(3-(x+1)**2,0))+rng.uniform(0,1)**2*1.1+1e-6
    else:
      x=-np.exp(rng.uniform(-2,4))
      z=np.sqrt(max(3-(x+1)**2,0))+np.exp(rng.uniform(-4,4))
    ymin=np.sqrt(max(0.,4-z*z-(x+1)**2))
    A=coeff(x,z,U,W,5)
    for y in np.linspace(ymin,1,11):
      n+=1
      F=jet(x,y,z,A)
      c=(x*x+y*y+z*z-1)/(2*z)
      if y!=1:
        if F[1]<0 or max(F[2:6])>0:print('FAIL',i,x,y,z,F)
      elif max(F[2:])>0:print('FAIL EXT',i,x,y,z,F)
      vals=[F[2]/(F[0]*z**2),F[3]/(z**2*abs(A[0,1])),F[4]/(z**2*abs(A[0,1])),F[5]/(z**2*abs(A[0,1])),F[6]/(F[0]*z**2) if y==1 else -100]
      for j,s in enumerate(vals):
         if s>Rmax[j]:Rmax[j]=s;arg[j]=(x,y,z)
 print('tested',n,'samples','F_ab ratio unit F*z²; F_ac,F_bc,F_cc unit A1*z²; F_extab unit F*z²')
 print('max',Rmax)
 print('where',arg)
if __name__=='__main__':
 import sys
 run(*moments(*sys.argv[1:2]),'all')
