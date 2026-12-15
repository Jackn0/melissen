from coeff import coeff,U
from math import sqrt

def test(m,points,extra):
    for idx,(f,co) in enumerate(coeff(m)):
       p=sum(co[0][3])/U/4
       worst=1e99
       at=None
       for x,y in points:
          b=x*x;a=b*y;c=1;s=sqrt(a*b+a+b)
          h=[a,b,c]+[sum(sum(col)*v/(2*U) for col,v in zip(row,(a,b,c,s))) for row in co]
          D=max(h)
          events=[(1/v**2,-1) for v in h[3:]]
          def fill(a,b,c,w):
             k=a+b+c+2*sqrt(a*b+b*c+c*a)
             if k>=D:return
             events.append((1/k**2,w))
             fill(a,b,k,w);fill(b,c,k,w);fill(c,a,k,w)
          for i,j,k in f[1:]:fill(h[i],h[j],h[k],-1)
          # Additional exact terms on both sides of fractional comparison.
          last=1+int(p)*int(p)*(a+b)+2*int(p)*s
          last=1+p*p*(a+b)+2*p*s
          for j in range(1,extra+1):
             v=1+(p+j)**2*(a+b)+2*(p+j)*s
             events.append((1/v**2,-1));fill(a,last,v,-1);fill(b,last,v,-1)
             last=v
          last=1
          for j in range(1,int(p)+2+extra):
             v=1+j*j*(a+b)+2*j*s
             w=1 if j<=int(p)+extra else p-int(p)
             events.append((1/v**2,w))
             fill(a,last,v,w);fill(b,last,v,w)
             last=v
          events.extend([(1/min(h[4:])**2,0),(1/D**2,0)])
          flat=slope=0.
          for t,w in sorted(events,reverse=True):
             if w>=0 and t<=1/min(h[4:])**2+1e-10 and t>=1/D**2-1e-9:
                gap=flat-t*slope
                if gap<worst:worst=gap;at=(x,y,sqrt(t),1/D,p)
             flat+=t*w;slope+=w
       print(m,idx,worst,*at)
if __name__=='__main__':
   import sys
   for m in range(3,int(sys.argv[2])+1):test(m,[(i/20,j/8) for i in range(21) for j in range(9)],int(sys.argv[1]))
