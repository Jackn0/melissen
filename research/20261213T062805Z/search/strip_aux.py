"""Independent exact finite details for the strip integral and thin triangles."""
import math
from fractions import Fraction as F
from tri_quarter import x,y,rx,ry,q,w,s,coeff,bern
def gamma():
   scale=2**35
   pi0,pi1=F(31415926535,10**10),F(31415926536,10**10)
   # Machin via exact consecutive partial sums.
   def bounds(z):
      t=F(1,z)
      a=sum((-1)**k*t**(2*k+1)/(2*k+1) for k in range(12))
      return a,a+t**25/25
   a,b=bounds(5);c,d=bounds(239)
   assert pi0<16*a-4*d<16*b-4*c<pi1
   bends=[1]
   def gen(a,b,c):
      t=math.isqrt(a*b+b*c+c*a)
      assert t*t==a*b+b*c+c*a
      k=a+b+c+2*t
      if k>192:return
      bends.extend((k,k))
      gen(a,b,k);gen(a,c,k);gen(b,c,k)
   gen(0,1,1)
   bends.sort()
   i=0;ss=F(0);r=F(0)
   worst=F(0)
   for j in range(128,192*128):
      while i<len(bends) and 128*bends[i]<=j:
          k=bends[i];ss+=F(1,k*k)
          r+=F(math.isqrt(scale**2//k)+1,scale)
          i+=1
      # Next breakpoint is >= upper endpoint.
      p=F(j,128);P=F(j+1,128)
      E=i+p*p*(4/pi1-ss)
      b=F(math.isqrt((j+1)*scale**2//128)+1,scale)
      H=F(4,3)*b*r-i+P*P*(4/pi0-ss)/3
      assert H*20<E*13
      worst=max(worst,H/E)
   print("Strip integral, bins",192*128-128,"bends",len(bends),"max upper",float(worst))
def thin():
   h=(x+y)/(1-x*y);a=1/rx;b=1/ry;X=q(x);Y=q(y)
   v=w(x,rx);u=w(y,ry)
   for f in [2*(u+v),2*a*a*(v*X*X+u),2*b*b*(v+u*Y*Y),2*a*b*(v*X+u*Y)]:
      z=s.cancel(2+s.Rational(11,10)*h-f).subs({x:x/40,y:y/40})
      P,D=s.cancel(z).as_numer_denom()
      if D.subs({x:0,y:0})<0:P,D=-P,-D
      assert all(c>=0 for row in bern(s.Poly(P,x,y)) for c in row)
      print("Bernstein denominator",s.factor(D))
   H=F(1,80);c=F(13,20)
   assert 4*c==F(13,5)
   assert (4*c)**13*H**7<F(27,100)**13*(1-3*H/2)**20
   assert F(16,9)*H**2/(1-3*H/2)**3*100<F(3,100)
   assert F(2999,1000)/((1+H)**2*(1+H/2)**2)>F(285,100)
   assert (1+F(948,1000))*F(81,100)/F(19,10)>F(83,100)
   factor=F(285,100)*10*F(83,100)/(1+H)**6
   assert factor*F(65,1000)>F(11,10)+F(27,100)
   assert factor*F(55,1000)>F(11,10)+F(3,100)
   print('thin factor lower',float(factor))
if __name__=='__main__':
   gamma();thin()
