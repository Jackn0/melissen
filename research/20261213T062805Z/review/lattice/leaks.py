from model import *
def allcases():
 for ix in range(13,33,1):
  for iy in range(ix,33,1):
   x=ix/20;y=iy/20
   if x*y<1 or x*y>1.9:continue
   for j in range(11):
    u=j/10*sqrt(x*y-1);d=x*y-u*u;a=x/d;b=y/d;c=-u/d
    yield a,b,c
    yield b,a,c
 yield .625,.625,0
def term(a,b,c,u,k=1):
 q0=a+b+2*c
 alpha=(1-u)/(1+u)
 Q=lambda x,y:a*x*x+2*c*x*y+b*y*y
 d1=Q(1+alpha,1)-q0
 d2=Q(2,1)-q0
 d=Q(1,1+u)-q0
 leak=(1+d1/.69)*exp(-pi*d1)*(1-exp(-pi*(d2-d1)))
 return leak/(1.36*d),a,b,c,u,d,d1,d2
if __name__=='__main__':
 for j in [0.0001,.1,.3,.6,.8,1]:
    print(max(term(a,b,c,j*(sqrt((b+c)**2+.4*b)-(b+c))/b) for a,b,c in allcases()))
