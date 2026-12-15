"""Sharp constant five for the angular deficit estimate. Exact rational boxes."""
from fractions import Fraction as F
from math import isqrt


def payment(q):
    q = max(F(4,3), min(F(2), q))
    return min(2*q-2,1)-4*(3-q-2/q)


def accept(t):
    (x,X),(y,Y),(u,U)=t
    if y>X:
        return 'outside'
    Y=min(Y,X)
    lo=x+u*y
    hi=X+U*Y
    E=min(1,max(0,2*hi-2))
    surplus=4*(3-hi-min(X,X*X/lo)-min(Y,Y*Y/lo))-E
    if y==0:
        required=payment(1/x)+2
    else:
        q=X*X+Y*Y-lo*lo
        v=2+q/(x*y if q>=0 else X*Y)
        k=2**36
        root=F(1+isqrt(max(0,k*k*v.numerator//v.denominator)), k)
        required=payment(1/x)+payment(1/y)+payment(min(hi/(x*y),root))
    if surplus>=required:
        return 'ok'
    return None


def main():
    todo=[(((F(1,4),F(1)),(F(0),F(3,4)),(F(0),F(1))),0)]
    counts={'outside':0,'ok':0}
    depth=0
    while todo:
        t,n=todo.pop()
        depth=max(depth,n)
        r=accept(t)
        if r:
            counts[r]+=1
            continue
        if n>=60:
            raise ArithmeticError(t)
        i=max(range(3),key=lambda k:t[k][1]-t[k][0])
        a,b=t[i]
        m=(a+b)/2
        for j in [(a,m),(m,b)]:
            todo.append((t[:i]+(j,)+t[i+1:],n+1))
    print(counts,'depth',depth)


if __name__=='__main__':
    main()
