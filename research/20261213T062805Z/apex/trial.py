from joint import *
import re
def data():
    with open("dense.log") as f:s=f.read()
    for line in re.findall(r'\[(.*?)\]',s.replace('\n',' ')):
        yield np.fromstring(line,sep=' ')
def middle(X,n,R,W):
    k,p,e,u,v,b,j,L,l,M,_=X
    Sc=8*b-10*j
    C=(np.sqrt(n)-1)*u/4+(n*n-1)*v/4
    if W:print('Wlimit',Sc-2*M,'L',l,end=' ')
    else:print('Tlimit',(Sc-C)/3,'L',L,end=' ')
    # h small
    h=np.linspace(0,.09,251)[:,None]
    y=np.hypot(1,h)-h
    D=R*y*y if W else R+h*0
    r=1+np.linspace(0,1,701)[None,:]*(D-1)
    c=.5-np.arctan(h)/pi
    gamma=y**3/(2*(1+y*y))
    delta=gamma/(1+y)**4
    eta=np.divide(h,4*np.arcsinh(h),out=h*0+.25,where=h>0)
    def Q(x):
        def H(k):
            w=k*x*x
            return np.where(w>=eta,w-eta-eta*np.log(w/eta),0)
        return x*x*((1-k)/pi-h*c)-p*x-H(gamma)-2*H(delta)
    A=Q(D)-Q(r)
    Z=A[1:]/h[1:]+3*np.arcsinh(h[1:])/2
    print('sm',round(Z.max(),6),'at',np.unravel_index(Z.argmax(),Z.shape)[0],round(np.max(A[0,:-1]),7))
if __name__=='__main__':
    for i,X in enumerate(data()):
        print('band',i)
        for R in [5+i/4,5.125+i/4,5.25+i/4]:
            for W in [False,True]:middle(X,5.25+i/4,R,W)
