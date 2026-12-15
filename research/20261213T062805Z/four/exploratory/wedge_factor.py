import sympy as sp
u,Phi,pi0,T=sp.symbols('u Phi pi0 T')
c=sp.sqrt(1-u*u)
F=sp.Rational
P=F(15,64)
B=(1-28*Phi)/60
x=1-u/(2*c)
H0=P/2+Phi
alpha=((1+u*u)/4-u*u*T)/c
G=P*F(5,8)+F(1,32)-F(3,4)*Phi
f=alpha*x-G+(1-1/(2*c-u))/32-(P/2+c*(c+u*F(3,4))*Phi)*(F(3,4)-u/c)+u*B*(F(15,16)-2*u*x/c)
J=x*(F(1,4)+1/(4*(1+c))-T)/c+u*((H0-F(1,8))/(c*(1+c))+F(9,16)*Phi/(1+c)-Phi/c)+F(3,2)*Phi-2*B*x/c-((1+u/2)/(1+c)+F(1,4))/(32*(2*c-u))
print('symbolic factor difference',sp.factor(sp.together(f-u*u*J)))
