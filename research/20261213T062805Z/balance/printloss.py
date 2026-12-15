from finite import *
def losses(q,X,M=301):
    q=np.array(q)
    a,l,A,H=geom(q)
    k,lam,b=X[0],X[9],X[5]
    R=1/d(*q)
    r=np.linspace(1,R,M)
    p=X[1:4]
    L=[]
    for i in range(3):
        j,w=(i+1)%3,(i+2)%3
        u,e,y,h=geom(np.array([q[j]+0*r,q[w]+0*r,1/r]))
        E=h-k*(y+u[2]*r**2)-p[j]*e[0]-p[w]*e[1]-lam*np.sqrt(r)*(u[2]-.25-a[i]/2)
        L.append(E[-1]-E)
    print('R',round(float(R),4),'k',round(float(k),6),'λ',round(float(lam),5),'p',np.round(p,5),'b',round(float(b),6),'allow',round(float(9*b),4),'losses')
    print(np.round(np.array(L)[:,::M//10],4))
if __name__=='__main__':
    for z in [[0,1,1],[0,1,1.15],[0,1,1.5],[0,1,2],[0,1,4],[1,1,1]]:
        q=np.array(z)/64
        for cp in ([True,False] if z[2]<1.5 and z[0]==0 else [False]):
            X=program(q,36,cp,(.5,),m=11,inner=False)
            losses(q,X)
