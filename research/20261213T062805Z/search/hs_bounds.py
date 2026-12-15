from fractions import Fraction as Q
from math import factorial as fac
def require(x):
    if not x: raise ValueError('constant failed')
lo=Q(314159,100000)
hi=Q(22,7)
require(Q(1414,1000)**2<2)
x=lo*Q(1414,1000)
require(sum(x**k/fac(k) for k in range(36)) > Q(1000,12))
require(Q(27)*(1+1/(3*x))/(1-Q(4,3)**5*Q(12,1000)) < 31)
require(hi**32/fac(32)<Q(1,2**42))
require(Q(2,3**33)/(33*(1-Q(1,9)))<Q(1,2**42))
require(Q(2,fac(17)) < Q(1,2**42))
require(sum(Q(1,2)**k/fac(k) for k in range(64)) < 2)
require(Q(2,2**13*fac(13)) < Q(1,2**36))
print("s parameter bounds passed")
