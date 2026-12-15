from sympy import symbols,simplify,sqrt,diff,factor,Rational
u,j=symbols('u j',real=True)
v=(1+j*u)/2;d=v-u
M=1-d*d;K=M+v*v
s=[v*(1+d)/((2-v)*(1-d)),v*(1-d)/((2-v)*(1+d)),M/(v*(2-v)*K), M*v/((2-v)*K)]
A,B,C,J=[1/x for x in s]
ell=[2*x/((2-v)*sqrt(K)) for x in [v+d,v-d,1-v]]
e=[1-r for r in s]
n=[sqrt(l*l+a*a)for l,a in zip(ell,e)]
w=[(1+x)*(a+b)**2/(4*b) for x,a,b in zip(s,e,n)]
tau=[l/(a+b)for l,a,b in zip(ell,e,n)]
for i in (0,1):
    assert factor((ell[i]+ell[2])**2-4*s[i]*s[2])==0
def first(f):return tuple(simplify(x.subs(u,0)) for x in (f,diff(f,u)))
assert [first(x)[0] for x in [A,B,C,J,w[0],w[2]]]==[1,9,1,4,Rational(2,3),Rational(1,3)]
out=[first(x)for x in [w[0]+w[2]-1,1-J/(sqrt(A)+sqrt(C))**2,1-B/(sqrt(J)+sqrt(C))**2,s[3]**2-Rational(1,16),tau[1]]]
for (a,b),v in zip(out,[Rational(1,3),Rational(3,2),Rational(7,3),(1+2*j)/24,Rational(3,4)]):
    assert a==0 and simplify(b-v)==0
print('Penta endpoint coefficients checked',out)
assert Rational(83,100)<(1+sqrt(Rational(9,10)))*Rational(81,190)
print('Increment factor checked')
