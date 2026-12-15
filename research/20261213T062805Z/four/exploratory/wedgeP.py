from staged import *
def wp(t,r,P):
 a=1-(1-t)*r
 u=(1+t*r)/(1+t)
 v=(1+t*a)/(1+t)/(1+t*t*r)
 w=r*(1+t*a)/(a*(1+t)+1-t)
 q=r*(1+a)/(1+t)
 if P==0:
  eq=u*u*(a*a-t*t*q*q)-q*(1+t*t*q)*(a*a+q)
  up=a**4+2*u**4+q*q
 else:
  eq=4*a*v*u*u*(a*v-w*w)-w**4*(a+v)**2
  up=a**4+u**4+v**4+w**4
 h=1/(1+t)**2
 j=1/(1+2*t)**2
 base=1+sum(sorted([z*z for z in [t*t,t**4,t**6,h,h,j,j]],reverse=True)[:3])
 return eq,up,base,base-up,a,u,v,w,q
for t in [0,.1,.2,.3,.4,.5,.6,.7,.8,.9,.99,1]:
 for P in range(2):
  lo=0;hi=1
  for i in range(60):
   r=(lo+hi)/2
   if wp(t,r,P)[0]>0:lo=r
   else:hi=r
  print(t,P,r,wp(t,r,P))
