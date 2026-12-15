"""Verify by closed rational boxes that all incoming payments can be made."""
from fractions import Fraction as Q
from math import isqrt

def G(t):
    if t<=Q(10,7):
        return Q(0)
    t=min(t,2)
    return (t-1)*(Q(7,2)-Q(5,t))

def root_upper(r):
    n=1<<24
    return Q(1+isqrt(n*n*r.numerator//r.denominator),n)

def check(box):
    (x,X),(y,Y),(z,Z)=box
    if x<y and X<y:
        return 1
    Y=min(Y,X)
    l=x+y*z
    h=X+Y*Z
    A=G(1/x)
    B=G(1/y) if y else 1
    # Only need a certificate if some input can owe a positive payment.
    if y:
        q=X*X+Y*Y-l*l
        cap=2+q/(x*y if q>=0 else X*Y)
        C=G(min(h/(x*y),root_upper(max(Q(0),cap))))
    else:
        C=1
    if A+B+C==0:
        return 2
    # w=c/ab, x=1/a, y=1/b. Other terms <= w and <= x.
    T=Q(5,2)*(3-h-min(X,X*X/l)-min(Y,Y*Y/l))-max(h-1,0)
    if T>=A+B+C:
        return 3
    return 0

def main():
    def verify(box,k=0):
        nonlocal depth
        depth=max(k,depth)
        ok=check(box)
        if ok:
            num[ok]+=1
            return
        if k>=54:
            raise ArithmeticError(box)
        j=max(range(3),key=lambda i:box[i][1]-box[i][0])
        l,h=box[j]
        m=(l+h)/2
        for r in [(l,m),(m,h)]:
            verify(box[:j]+[r]+box[j+1:],k+1)
    num=[0]*4
    depth=0
    verify([(Q(1,4),Q(1)),(Q(0),Q(1)),(Q(0),Q(1))])
    print("verified: leaves",sum(num),"outside",num[1],"no income",num[2],"surplus",num[3],"depth",depth)
if __name__=='__main__':
    main()
