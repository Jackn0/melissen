"""Numerical testing, not an interval certificate."""
import numpy as np
def test(n=160):
  x,y=np.meshgrid(np.linspace(.001,1,n),np.linspace(.001,1,n))
  # u,v,w
  def g(z):
      a=np.clip(z,10/7,2)
      return (a-1)*(3.5-5/a)
  best=100
  for j in range(n+1):
    w=x+y*j/n
    u=y*y/w;v=x*x/w
    D=3-u-v-w
    T=2.5*D-np.maximum(0,w-1)
    def h(a,b,c):
        return g(np.minimum(1/a,np.sqrt(np.maximum(0,2+(b*b+c*c-(b*c/a)**2)/(b*c)))))
    z=x*y/w
    A=h(x,y,z);B=h(y,x,z);C=h(z,x,y)
    m=(x>=y)&(A+B+C>1e-7)
    if not m.any():continue
    P=np.where(m,T-A-B-C,100)
    mm=np.unravel_index(np.argmin(P),P.shape)
    if P[mm]<best:
        best=P[mm];q=mm
        row=[r[q] for r in [x,y,w,u,v,T,A,B,C]]
  print(round(best,7),np.round(row,7))
if __name__=='__main__':test()
