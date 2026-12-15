"""Small rational checks for the square-lattice bound and cone variation."""
from fractions import Fraction as Q
def expneg_upper(v):
    term=Q(1);total=term
    for j in range(1,25):
        term*=v/j
        total+=term
    return 1/total
def check(b):
    if not b: raise ArithmeticError
lo=Q(314,100);hi=Q(22,7)
for x,n in [(Q(1),368),(lo/3,352),(lo*Q(3,5),153),(lo,44),(lo*Q(4,3),16),
            (7-hi,22),(lo*Q(4,15),434),(2*lo/3,124),(7-4*hi/3,61)]:
    check(expneg_upper(x)<Q(n,1000))
check(expneg_upper(3*lo)<Q(1,10000) and expneg_upper(5*lo)<Q(1,1000000))
c=Q(1001,1000)
A=c*(Q(2*352+153+44+16,1000)+Q(22,632))
B=c*(1+Q(6,5)*Q(434,1000)+Q(3,2)*Q(124,1000)+Q(7,4)*Q(44,1000)
      +Q(61,1000)*3/(4*lo)*(Q(7000,632)+Q(368000,632**2)))
check(A<1 and B<2)
print('rank bounds',A,B)
a=Q(2,1)/Q(152,100)-1
check(Q(45,100)*a+Q(5,8)*a*a>Q(1,5))
check(expneg_upper(1-hi/5)/(lo/5)<1+Q(20,69))
print('cone argument passed')
c0=Q(9,20)*Q(20,17)**2
p=Q(9,16)*Q(3,4)**4
m0=-p-c0*Q(3,5)**4*Q(9,8)
m1=p/3-c0*Q(3,5)**3*Q(5,4)/3
check(m0>-Q(3,10) and m1>0)
check(Q(50,47)*Q(100,97)**3<Q(5,4))
check((Q(4,5)**4+Q(1,4))/2<Q(1,3))
print('CONE.md: intercept and slope',m0,m1)
