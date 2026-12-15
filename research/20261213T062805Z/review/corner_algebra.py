"""Independent symbolic identities used in the corner exchange proof."""
import sympy as sp
def eq(x):
    assert sp.cancel(x)==0,sp.factor(x)
h,g,f=sp.symbols("h g f",positive=True)
def angle(h,g):
    c=sp.sqrt(h*h+g*g+h*h*g*g)
    b=c-h*g
    m=g-h*b
    eq((g*c-h**3)*b-m*(h*h+g*g))
    eq((h*c+g*h*h)*b-h*(h*h+g*g))
    eq(h*h+m*m-b*b*(1+h*h))
    return b,m,c
b,m,c=angle(h,g)
w,n,_=angle(h,f)
# Direct bilinear products of the two half-angle unit vectors.
M,N,H=sp.symbols('M N H')
s,d,ex,ey= H**2-M*N,H*(M+N),M*N+H**2,H*(N-M)
eq(s*s+d*d-(M**2+H**2)*(N**2+H**2))
eq(ex*ex+ey*ey-(M**2+H**2)*(N**2+H**2))
eq((M*M-H*H)*ex+2*M*H*ey+s*(M*M+H*H))
eq((N*N-H*H)*ex-2*N*H*ey+s*(N*N+H*H))
print('Angles and both outward normal projections passed.')
k,X,Y,T,p,q,x,y,a=sp.symbols('k X Y T p q x y a')
# Invert points in physical coordinates back to the strip and transform a generic disk inequality.
b=(k*(p*p+q*q)-2*(X*p+Y*q)+T)/(2*q)
L=(x-a)**2+y*y
xx,yy=p-2*q*y/L,q-2*q*(x-a)/L
S=b*a*a+2*a*(k*q-Y)+2*q*k
eq(L/(2*q)*(k*(xx*xx+yy*yy)-2*X*xx-2*Y*yy+T)
   -(b*(x*x+y*y)-2*((k*q-Y+a*b)*x+(k*p-X)*y)+S))
q0=2/(1+h*h)
eq(((q0*c)**2+q0**2-2*q0)/(2*q0)-g**2)
eq((4-2*q0)/(2*q0)-h**2)
print('Physical orientation, marked disk and wall transforms passed.')
t,u,v=sp.symbols('t u v',positive=True)
def bracket(r,s):return (r[0]*s[3]+s[0]*r[3])/2-r[1]*s[1]-r[2]*s[2]
A0=[0,0,1,4]
def side(u,v):
    k=(u*u+v*v)*t**2-2*u*v*t
    X=2*k/u+2*t*(t*v/u-1)
    Y=2*t*t-1
    return [k,X,Y,(X*X+Y*Y-1)/k]
E=side(u,v)
for z,bend in [(2/u,u),(2/u+2/(u*v),v)]:
    eq(bracket([bend**2,bend**2*z,1,bend**2*z*z],E)-1)
eq(bracket(E,A0)+1-2*((t*v-u)**2+(t*t-1)*(u*u-1)))
print('E2 with A2, A3 and A0 passed.')
z,s,d,ex,ey,pa,pb=sp.symbols('z s d ex ey pa pb')
W=1+s*z;R=a*W
D=[k,pa,pb,T]
C=[1/R,a*z*ex/R,a*z*ey/R,(a*a*z*z-R*R)/R]
A=[1/a,0,0,-a]
eq(W*bracket(D,C)-bracket(D,A)+z*(pa*ex+pb*ey+a*k*s)-a*k*(1-s*s)*z*z/2)
S,D=sp.symbols('S D')
a=1/h**2; B=1/g**2; R=a*W
P=2/(h*g)+D*B/S-d*a*z
eq((P-D*R/S).subs(z,(2*S/(h*g)+D*(B-a))/(a*(d*S+s*D))))
mu=D*h/(2*g);H=d/(2*h)
e=S*(1-H*g*z)+mu
eq(e-S*P*h*g/2)
w=sp.symbols('w')
xi=2*e/(S*w+sp.sqrt(S**2*w**2+4*mu*e))
eq(mu*xi*xi+S*w*xi-e)
print('Moving center, second wall and second corner satellite passed.')
T,U,r,b,m=sp.symbols("T U r b m", positive=True)
A=[1,0,1,0]; left=[0,0,-1,0]; right=[0,0,1,4]
V=[0,2,0,0]; O=[T*T+U*U-1,2*T*U,2*U*U-1,4*U*U]
for i in range(4):
    eq((T*T+U*U-1)*A[i]+T*T*left[i]+U*U*right[i]+T*U*V[i]-O[i])
G=r*r+b*b-1
C=[G,2*m,2*r*r-1,(4*m*m+(2*r*r-1)**2-1)/G]
eq(bracket(V,C)+4*m)
eq(bracket(C,left)+1-2*r*r)
eq(bracket(C,right)+1-2*b*b)
eq(bracket([1,2*z,1,4*z*z],C)-1-2*((G*z-m)**2-r*r*b*b)/G)
print('Middle satellite Lorentz record, sign and exact contact passed.')
print('PASS')
