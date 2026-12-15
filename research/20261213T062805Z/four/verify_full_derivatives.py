"""Interior estimates for derivative bounds on all greedy L descendants."""
from fractions import Fraction as F

def check(cuts=1000):
    def antiderivative(u):
        return -(2/F(101,100)**2)*(F(12,25)/(1+u)**5-F(31,80)/(1+u)**4+F(1,9)/(1+u)**3)
    mass=antiderivative(F(2,5))-antiderivative(F(1,50))
    assert mass > F(8,27)
    print('mass lower bound',mass)
    assert cuts%50==0
    worst=F(0)
    for j in range(cuts//50,2*cuts//5):
        a,b=F(j,cuts),F(j+1,cuts)
        loss=F(8,27)/a-F(1,3)+F(11,45)*b
        gain=F(0)
        for n in range(1,int(F(2,5)/b)+1):
            u=n*b
            s=1+b*b/2
            K=1+2*u*s+u*u
            A=(1+u/s)/K
            delta=n*a/(2*s**3*K)
            assert K<3 and A>F(2,3)
            gain+=2*(3*A*A-2*A+delta+F(1,3))/K**2
        if gain-loss<worst:
            worst=gain-loss
            arg=(a,b)
        assert gain-loss >= -F(3,5),(a,b,float(gain-loss))
    print('interval count',2*cuts//5-cuts//50,'worst',arg,'lower bound',worst*10000//1,'/10000')
    print('PASS')

if __name__=='__main__':
    check()
