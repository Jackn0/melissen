from plane import *
t=.25
p0=phi(t,1,.25)
def b(u,v):
 A=sqrt((1+u+v)*u*v)
 G=sum(r*r*atan(A/(r*(1+u+v))) for r in (1,u,v))/pi
 q=max(1,u*(sqrt(1+u+v)+sqrt(v))**2/(1+u)**2)
 return (15/64+2*max(.01,p0-(v-.25)/64))*A-G+q*q/32-.001*(1+u)*(2*q-1-u)
if __name__=='__main__':
 for x in [.25,.2501,.251,.26,.27,.28,.29,.30,.31,.32,.33,.34,.35,.36,.37,.38,.45,.5,.7,.9,1.0]:
    print(x,min((b(i/1000,x),i/1000) for i in range(int(1000*x),1001)),b(1,x))
 for u,v in [(1,-1),(1,0),(0,1),(-1,1),(-2,1),(-4,1),(-5,1),(-1,0)]:
    print(u,v,b(1+u*1e-6,.25+v*1e-6)*1e6)
