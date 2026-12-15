from math import *
import numpy as np
def trial(t=.22,s=.03,K=.054,L=.012,size=301):
 c=sqrt(1-s*s);w=s/c;th=asin(s)
 q=(1-s)/(1+s)
 al=((1+s*s)/4-s*th/pi)/c
 delt=c**3/(16*(1+c)**2)
 cap=min(q,(1-t/2)**2)
 lo=np.linspace(t,cap,size)
 def minX(r):
    return r+np.maximum(0,((1-s)*t+c*np.sqrt(r*r+2*r*t)-r)/(2*c*c))
 def wall(j):
    a=lo[:,None]
    b=lo[None,:]
    if j==1:a=1.
    if j==2:b=np.linspace(t,q,size)[None,:]
    g=np.sqrt(a*b)
    H=((a+b)*g-a*a*np.arctan(g/a)-b*b*np.arctan(g/b))/pi+t*t/2-np.maximum(0,(g/(np.sqrt(a)+np.sqrt(b)))**4-t*t)
    A=H-K*(a+b)*g+L*(a-b)*(1-4/pi*np.arctan(g/a))
    def test(X):
       return A+2*g*((K-1/pi+al)*X-t*t/(4*c*X)+np.maximum(0,2*delt*X-t*t/(2*c*X))-2*L*th*w/pi)
    if j==0:
       lower=np.maximum(minX(a)-w*g,minX(b)+w*g)
       upper=1-w*g
       cross=2*t*(1+c)/(c*c)
       val=np.minimum(np.minimum(test(lower),test(upper)),test(np.clip(cross,lower,upper)))
       mask=lower<=upper
    if j==1:
       val=test(1-w*g)
       mask=minX(b)<=1-2*w*g
    if j==2:
       val=test(b+w*g)
       mask=(minX(a)<=b+2*w*g)&(b+2*w*g<=1)
       mask=mask&(b<q)
    val[~mask]=1
    i,j=np.unravel_index(val.argmin(),val.shape)
    return round(float(val[i,j]),6),round(float(a if type(a)==float else a[i,0]),4),round(float(b[0,j]),4)
 def triple(u,ma):
    a=ma
    b=lo[:,None];cc=lo[None,:]
    h=np.sqrt(a*b*cc/(a+b+cc))
    E=(a+b+cc)*h*(1/pi-K)+t*t/2+L*(b+cc)
    for r in (a,b,cc):E-=(r*r+4*L*r)*np.arctan(h/r)/pi
    E[(cc>b)|(4*a*b*cc>(a+b-a*b)**2)]=1
    i,j=np.unravel_index(E.argmin(),E.shape)
    return round(float(E[i,j]),6),round(float(b[i,0]),4),round(float(cc[0,j]),4)
 res=[wall(i) for i in range(3)]+[triple(0,1.),triple(0,q)]
 loss=(1 if t>=(1-s)/(2*(1+c)) else 3)*t*t*atanh(s)/2
 Q=res[3][0]+res[4][0]+2*res[1][0]+2*res[2][0]-loss
 return round(Q,6),round(loss,6),res
if __name__=='__main__':
 for s in [.00001,.01,.02,.04,.08,.12,.16,.2,.23,.25,.3,.4,.5]:
    print(s,trial(s=s))

