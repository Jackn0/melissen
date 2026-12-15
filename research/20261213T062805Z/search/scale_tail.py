from scale_lp import *
import inspect
exec(inspect.getsource(G).replace('def G(', 'def G2(').replace('    return U,A,S,h','''    T=S[:,None]/pi-F[:,0]+2*F[:,2]*t-F[:,1]*t*t
    for j in range(3):T-=np.maximum(0,r[:,j:j+1]-t)**2*A[:,j:j+1]
    return U,A,S,h,T/t'''))
exec(inspect.getsource(data).replace('def data(', 'def data2(').replace('    t=t[t<R]','    t=np.unique(np.r_[t[t<R],np.array([8,10,12,16,20,25,32,48,64,96,128,192,256,384,512,768,1024])])').replace('    b=G(j,j,j*0,t)[0][0]','    b,_,_,_,tail=G2(j,j,j*0,t)\n    b=b[0]').replace('u,A,S,h=G(', 'u,A,S,h,T=G2(').replace('n],S,h)', 'n],S,h,A,T,tail[0])'))
def tailfit(d,L,regular=True,force=True,nu=.1,low=False):
    R,r,t,x,y,z,b,u,c,S,h,A,T,tail=d
    k=np.where(t==1.)[0][0];j=np.where(t==L)[0][0]
    ids=np.where((t<L)&((t!=1.) if low else (t>1.)))[0]
    h=h*(z==0)
    q=R/4
    radii=np.array([x,y,z]).T
    pad=np.sum(A*(2.4/R*np.maximum(0,radii**2-q*q)-np.maximum(0,radii-q)**2/q),axis=1)
    raw=u-np.outer(h/R,b)
    weighted=T[:,j]-tail[j]*h/R-pad
    w=raw[:,ids]/t[ids]
    C=np.cumsum(c[:,::-1],axis=1)[:,::-1][:,1:]
    if regular:
        C=np.column_stack([c@np.sqrt(r), c@r, c@(r**.25), -c@(r**(-3.))])
    M=np.column_stack([w,weighted,C,S/R-2*h,x**nu*(1.-(z==0)*(x+y)/(2*R))])
    y0=raw[:,k]
    g=np.r_[1/t[ids],1/L,np.zeros(M.shape[1]-len(ids)-1)]
    if low:g=np.r_[t[ids]**(-.36),1/.36/L**.36,np.zeros(M.shape[1]-len(ids)-1)]
    M=np.vstack([M,g]);y0=np.r_[y0,.99999]
    weights=np.maximum(1,np.max(abs(M),axis=1)/1e3)
    M/=weights[:,None];y0/=weights
    bounds=[(0,None)]*(len(ids)+1+C.shape[1])+([(0,0)] if force else [(None,None)])+[(None,None)]
    pick=np.r_[np.arange(len(M)-1)[::max(1,len(M)//1600)],len(M)-1]
    for it in range(100):
        res=linprog(np.r_[np.zeros(M.shape[1]-1),-1],A_ub=M[pick],b_ub=y0[pick],bounds=bounds,method='highs')
        if not res.success:
            print('bad',R,res.message);return
        v=M@res.x-y0
        if v.max()<1.e-6:break
        pick=np.r_[pick,np.argsort(v)[-min(250,np.sum(v>1.e-6)):]]
    K,slack=res.x[-2:]
    gamma=res.x[:len(ids)]/t[ids]
    coeff=res.x[len(ids)]
    B=(b[k]-b[ids]@gamma-tail[j]*coeff)/R-2*K
    dem=lambda v:round(float(v),6)
    print('R',R,'L',L,'K',dem(K),'B',dem(B),'slack',dem(slack),'c',dem(coeff),'c2/pi',dem(2*coeff/pi),'mass',dem(gamma.sum()),'atoms',sum(gamma>1e-8),flush=True)
    print('tight',[(tuple(round(float(v),2) for v in [x[i],y[i],z[i]]),dem(-d/weights[i])) for i,d in sorted(zip(pick,res.ineqlin.marginals),key=lambda w:w[1]/weights[w[0]])[:5] if i<len(x)],flush=True)
    return res
if __name__=='__main__':
    import sys
    for R in map(int,sys.argv[1:]):
        d=data2(R,n=36,nk=115)
        for L in [10,16,25,48,96,192,384,768]:
            if L<=R/4:tailfit(d,L)
