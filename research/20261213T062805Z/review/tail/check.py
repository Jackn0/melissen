"""Universal tangent-gap area bound. Integer dyadic arithmetic only."""
from functools import lru_cache
from collections import Counter
from fractions import Fraction as F

Q=1<<56
N=34


def require(ok,reason):
    if not ok:raise ArithmeticError(reason)


def ceil(num,den):
    return -((-num)//den)


# c_k = integral (1-z^2)^k dz from 0 to 1
C=[F(1)]
for k in range(1,N+1):
    C.append(C[-1]*F(2*k,2*k+1))
coeff=[int(v*Q) for v in C]
last=ceil(C[-1].numerator*Q,C[-1].denominator)


@lru_cache(maxsize=200000)
def ratio(x,upper):
    """Bound atan(x)/x on a fixed grid via a geometric integrand expansion."""
    zz=x*x
    D=Q*Q+zz
    if upper:
        r=last
        for a in reversed(coeff[:-1]):
            r=ceil((a+1)*Q*Q+zz*r,D)
        return r
    r=0
    for a in reversed(coeff[:-1]):
        r=(a*Q*Q+zz*r)//D
    return r


@lru_cache(maxsize=200000)
def rem(x):
    """Upper bound of (x-atan(x))/x^3, extended continuously at zero."""
    ans=ceil(Q,3)
    if x:
        ans=min(ans,ceil((Q-ratio(x,False))*Q*Q,x*x))
    return ans


def atan_lower(x):
    return x*ratio(x,False)//Q


def atan_upper(x):
    return ceil(x*ratio(x,True),Q)


# pi/2 = 2 (atan(1/2) + atan(1/3))
HALF_CLOSE=2*(atan_lower(Q//2)+atan_lower(Q//3))
HALF_FAR=2*(atan_upper(Q//2)+atan_upper(ceil(Q,3)))


def check(box):
    u,U,b,B=box
    if u*u>3*Q*Q or b*u*u>Q**3:
        return -1
    c=(Q-B)*Q**3//(Q**3+B*U*U)
    C=ceil((Q-b)*Q**3,Q**3+b*u*u)
    if c>B:return -1
    C=min(C,B)
    # G(1/u)=u*(pi/2-atan(u)) = ratio(1/u), increasing with u.
    G0=u*(HALF_CLOSE-atan_upper(u))//Q
    G1=ratio(ceil(B*U,Q),False)
    G2=ratio(ceil(C*U,Q),False)
    F0=Q-G0
    F1=ceil(B*rem(b*u//Q),Q)
    F2=ceil(C*rem(c*u//Q),Q)
    den=G0+G1+G2
    scale=Q+2*U+ceil((B+C)*U*U,Q*Q)
    return ceil(scale*(F0+F1+F2),2*den)


def main():
    require(7*2*HALF_FAR<22*Q,"pi bound")
    require(4**2*575**5>1000**5,"power bound")
    conf=F(27,80)
    alpha=F(2,5)
    require(F(22,28)+conf*(2+F(22,7))*F(575,1000)/(1+alpha)<F(3,2),"constant")
    pending=[((0,2*Q,0,Q),0)]
    kinds=Counter()
    worst=0
    depth=0
    while pending:
        box,h=pending.pop()
        depth=max(depth,h)
        bound=check(box)
        if bound<0:
            kinds['omitted']+=1
        elif bound*80<=27*Q:
            kinds['accepted']+=1
            worst=max(worst,bound)
        else:
            u,U,b,B=box
            kinds['split']+=1
            if h>60:raise ValueError(box)
            if U-u>=B-b:
                m=(u+U)//2
                sub=((u,m,b,B),(m,U,b,B))
            else:
                m=(b+B)//2
                sub=((u,U,b,m),(u,U,m,B))
            pending.extend((child,h+1) for child in sub)
    require(kinds["split"]+1==kinds["accepted"]+kinds["omitted"],"cover")
    print("PASS pi < 22/7, 4^(-2/5) < 575/1000, constant < 3/2")
    print("PASS area/(r perimeter) <= 27/80",dict(kinds),"max depth",depth, "max bound",worst,"/",Q)


if __name__=="__main__":main()
