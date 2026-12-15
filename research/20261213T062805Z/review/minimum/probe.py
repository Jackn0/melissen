import math
from math import sqrt,cos,sin,atan2,asin,acos,pi
def diff(a,b):
    return pi/3+asin(1/(1+a))+asin(1/(1+b))-2*asin(sqrt(a*b/((a+1)*(b+1))))
def other(a):
    l,r=1,1e9
    for _ in range(100):
        b=(l+r)*.5
        if diff(a,b)>0:l=b
        else:r=b
    return r
def length(a):return sqrt(3)+sqrt(a*(a+2))
def angle(a,R=2.46,s=.4):
    D=length(a);u=R+s
    alpha=(D*D+u*u-(a+s)**2)/(2*D*u) if a<1e7 else (1+sqrt(3)-s)/u
    return acos(alpha)
def main():
  for i in range(17):
    a=1+i/10
    b=other(a)
    da=angle(a);db=angle(b)
    print(*(f"{x:.6f}" for x in [a,b,da*180/pi,db*180/pi,(da+db)*180/pi,length(a)-a]))
if __name__=="__main__":main()
