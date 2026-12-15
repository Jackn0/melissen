"""Final univariate bound for the five-face inequality. Python 3.9+."""
from fractions import Fraction as Q
from math import isqrt

def lower_root(x):
    return Q(isqrt((x.numerator*10**24)//x.denominator),10**12)
def bound(l,u,L):
    m=max(Q(0),L/(1+u)-1)
    s=2*lower_root(L)-2
    if s<=0 or not (0<=m<=1):
        raise ArithmeticError('domain')
    return ((1+u)/s)**2*(1-((l+m)/(1+m))**2)
def main():
    p=Q(17,10)**5
    w=Q(0)
    for i in range(7000,10000):
        l,u=Q(i,10000),Q(i+1,10000)
        v=2*bound(l,u,p/(1+u)**3)+bound(l,u,lower_root(p/(1+u)))
        if v>=2:raise ArithmeticError(i,v)
        if v>w:w=v;j=i
    print('PASS 3000 intervals, worst left endpoint',j,'/10000, upper bound',
          (w.numerator*10**7+w.denominator-1)//w.denominator,'/10^7')
if __name__=='__main__':main()
