from fractions import Fraction as Q
x=Q(314159,100000)*Q(1414,1000)
a=Q(22,10)
u=a*(a-1)/2
v=a*(a+1)*(a-1)*(a-2)/8
def check(flag):
    if not flag:raise ValueError
check(2*v<1)
check(Q(3)**16<Q(337,10)**5)
check(Q(4,3)**26<Q(45,10)**5)
check(Q(337,10)*(1+u/(3*x)+v/(9*x*x))/(1-Q(45,10)*Q(12,1000))<40)
print('extended estimates passed')
