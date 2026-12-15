from wall import *
def tw(s,v,e,T=.26,B=.02,K=P+.02):
 c=sqrt(1-s*s)
 x=max(1-s*v/c,v*v+s*v/c) if e==1 else 1+s*v/c
 alpha=((1+s*s)/4-s*asin(s)/pi)/c
 m=(1-v*v)*e
 return 2*alpha*v*x-G(1,v*v)+T*T/2*(1-v/(c*x))-K*v*(2*x-1-v*v)+s*B*(m*(1+v*v)-4*s*v*x/c)
if __name__=='__main__':
 for B in [.012,.02,.025,.03,.04,.05,.06]:
    for s in [.001,.02,.04,.08,.1,.15,.2]:
        print('B',B,'s',s,*(min((round(tw(s,i/1000,e,B=B),7),i/1000) for i in range(500,1001)) for e in [1,-1]))
