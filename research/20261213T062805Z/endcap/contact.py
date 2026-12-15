from test import *
def excess(w,d,p=.27,k=.254375,J=.015,t=.27):
    b,e,s,Lam,q,a=shape(w,d)
    H=2/(1-w*d)
    cap=H/2-p+p*p/(2*H)
    C=atan(e)/pi
    x=np.linspace(-1,1,1001)[:,None]
    z=np.linspace(p,min(1,cap),30)[None,:]
    y=np.minimum(1+w*x,1-d*x)
    # nearest circle: |x'|>=|x| on the other side, so |x| <= sqrt(y) (since wall spacing is 2 sqrt(r r')).
    y2=1-d*np.abs(x)
    ok=(y>=p)&(x*x<=(1-d*np.abs(x))*(1-w*np.abs(x)))
    y=np.minimum(y,((x-(d-w)*(1-z)/(1-w*d))**2+(H-(H-1)*z)**2-z*z)/(2*(H-(H-2)*z)))
    ok=ok&(x*x<=y*(1-np.where(x>0,w,d)*np.abs(x)))&(y>=p)
    E=(k*e-C)*(1-z*z)
    E=E+np.zeros_like(x)
    for h,X in [(w,x),(d,-x)]:
        s=h/hypot(h,1);c=1/hypot(h,1)
        alpha=((1+s*s)/4-s*atan(h)/pi)/c
        l=2*asinh(h)
        X2=e*(1-z)
        eta=(np.log1p(h*X)+np.log1p(h*X2))/(2*l)
        E+=(alpha-k)*(X+X2+h*(X**2+X2**2)/2)+s*J*(y*y+z*z-(1+h*X)**2-(1+h*X2)**2)-p*p*eta
        # exact max of loss due to integer truncation
        gamma=1/expm1(2*l)
        r=p/sqrt(2*l*gamma)
        u=0 if r>=1 else log(1/r)/l
        f=lambda u:gamma*(-expm1(-2*l*u))-p*p*u
        E+=p*p*(2*l*gamma-1-log(2*l*gamma))/(2*l)
    E-=.5*(p*p-t*t)
    mask=ok & (E==E)
    E[~mask]=-2.
    r,j=np.unravel_index(E.argmax(),E.shape)
    return float(E[r,j]),w,d,float(x[r,0]),float(y[r,0]),float(z[0,j]),e
if __name__=='__main__':
 for p in [.27,.28,.30,.35,.40,.45]:
    for w in [.000001,.02,.04,.06,.08]:
        print(p,w,' '.join(['%.1f'%(1000*excess(w,d,p)[0]) for d in [.05,.1,.15,.2,.25,.30,.35,.40,.45,.50,.55,.6,.65,.70,.75,.8,.85,.9]]))

