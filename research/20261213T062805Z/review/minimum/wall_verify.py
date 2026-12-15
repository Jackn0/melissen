"""Exact five-disk exchange in WALL_FIVE.md."""
from fractions import Fraction as F
from itertools import combinations
from verify import root,require,truncated_margin


def audit():
    c,C=root(F(3))
    a,A=(7+4*c)/3,(7+4*C)/3
    d,D=2+2*root(a)[0],2+2*root(A)[1]
    b,B=F("1.6943"),F("1.69431")
    h,H=1+c+root(b*(b+2))[0],1+C+root(B*(B+2))[1]
    require(h>A)
    L=d**2+(h-A)**2-(A+b)**2
    U=(a+B)**2-D**2-(H-a)**2
    require(min(L,U)>0)
    print("bracket margins",truncated_margin(L),truncated_margin(U))
    z=[tuple(F(i,1000) for i in q) for q in [
        (-542,1791,1789),(1254,3338,577),(2083,962,960),(1706,2367,490),(-2752,682,679)]]
    margins=[(x-X)**2+(y-Y)**2-(r+R)**2 for (x,y,r),(X,Y,R) in combinations(z,2)]
    for x,y,r in z:
        require(y>r and y<a and abs(x)<d)
        margins.append((d-abs(x))**2+(a-y)**2-(A+r)**2)
        margins.append(x*x+(h-y)**2-(B+r)**2)
    score=sum(r*r for x,y,r in z)
    require(min(margins)>0 and score>5)
    print("minimum squared margin",truncated_margin(min(margins)))
    print("square sum",truncated_margin(score))
    print("PASS")


if __name__=="__main__":audit()
