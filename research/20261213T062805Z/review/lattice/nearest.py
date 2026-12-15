from estimates import *
def ranks(x,n=50):
 for k in range(2,n):
    a,b=1/x,1/x+100
    for _ in range(40):
       q=(a+b)/2
       if 2*asin(1/sqrt(x*q))+(k-2)*asin(1/q)>pi:a=q
       else:b=q
    yield b
def ycut(x,Z):
 y0=1/x
 avail=2*sum((pi*k*k/x**1.5)*exp(-pi*k*k/x) for k in range(1,8))
 # 1−2h(x)=? theta(x)=1+2∑e−πx m²⇒1-2h(x)=theta+2x theta'=4πx^-1.5 ∑m² e^{-πm²/x}.
 l,r=y0,y0+3
 for _ in range(40):
    y=(l+r)/2
    if sum(h(max(y,j)) for j in Z)>avail:l=y
    else:r=y
 return y
def ratio(x,y,Z):
 return x*.5*sum(max(z,y)*dh(max(z,y))/(y*dh(y)) for z in Z[1:])
if __name__=='__main__':
 for k in range(5,85,3):
    x=k/100;Z=list(ranks(x));y=ycut(x,Z)
    print(x,y,ratio(x,y,Z),sqrt(x*y-1)/x)
