import numpy as np
x=np.arange(0,1.0001,.0002)
px=lambda c,x:np.polynomial.polynomial.polyval(x,c)
def test(c=[.1082,.0084,.1353,-.0858],d=[.3238,-.573,.301,-.547],h=.5,cc=[[.5,.135],[.55,.131],[.6,.126],[.65,.124],[.7,.118],[.75,.108],[.80,.091],[.85,.058],[.9,.0],[1,.0]],w=-.341):
    v=.0330;w=-.3405
    u=np.where(x<h,px(c,x),np.interp(x,*np.array(cc).T))
    H=np.where(x<h,px(d,x),np.where(x<.52,np.interp(x,[h,.52],[px(d,h),w*.52**2+v/.52**2]),w*x**2+v/(x+1e-18)**2))
    gap=[];arg=[]
    for b in np.array_split(np.arange(len(x)),200):
      X=x[b,None];y=x[None,:]
      f=3*u[b,None]-H[b,None]-6*X*X/(np.hypot(X,y)+1e-18)*(u[b,None]+u)**1.5
      gap.extend(f.min(axis=1));arg.extend(x[np.argmin(f,axis=1)])
    gap=np.array(gap);arg=np.array(arg)
    print('join',px(d,h),v,3*u[0],px(c,h),cc[0], 'worst',gap.min())
    for i in range(0,len(x),150):
      j=i+np.argmin(gap[i:i+150])
      print(round(x[j],4),round(gap[j],7),round(arg[j],4),u[j],H[j])
    for b in [.567,.5675,.568,.569,.57]:
      a=(1+b)/2;r=2/a-2
      integ=(sum(d[i]*h**(r+i)/(r+i) for i in range(len(d)))+np.trapezoid(H[x>=h]*x[x>=h]**(r-1),x[x>=h]))*2/a
      print(b,integ,np.pi**2/3*b*integ)
test(d=[.32435,-.573,.301,-.547],cc=[[.5,.1355],[.52,.1349],[.55,.131],[.6,.126],[.65,.124],[.7,.118],[.75,.108],[.80,.091],[.85,.058],[.9,.0],[1,.0]])
