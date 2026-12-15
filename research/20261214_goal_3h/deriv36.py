import numpy as np, json,gzip
from pathlib import Path
from scipy.optimize import root
F=[json.loads(s)for s in gzip.open(Path(__file__).resolve().parents[1]/'20261213T062805Z/four/core4.jsonl.gz')]
def test(shape,lam,t):
 f=F[shape]
 c=t;b=1-lam*c;a=(1-b*c)/(b+c)
 z=np.array([a,b,c])
 def functions(y):
    r=np.r_[np.inf,np.inf,np.inf, np.exp([0,*y])]
    area=np.zeros(7);L=np.zeros(3);p=[0]*3;children=[]
    for q in f:
        i,j,k=sorted(q)
        if j<3:
            l=3-i-j
            p[l]=k
            area[k]+=2*np.arctan(z[l])
        else:
            if i<3:L[i]+=np.sqrt(r[j]*r[k])
            d,e,g=1/r[[i,j,k]]
            h=1/np.sqrt(d*e+d*g+e*g)
            children.append(1/(d+e+g+2/h))
            for n in q:area[n]+=np.arctan(h/r[n])
    return area[4:]-np.pi,p,r,L,children
 v=root(lambda y:functions(y)[0], [0,0,0],tol=1e-13)
 w,p,r,L,d=functions(v.x)
 U=L.sum()-2*L
 R=r[p[0]]+U[0]*(1-a*a)/(2*a)
 r=r/R; d=np.array(d)/R;U=U/R
 M=U[:2]*(1+r[p[:2]])/(2*z[:2]*(1+z[:2]**2))
 S=z[:2]**4+2*(z[:2]/(1+z[:2]))**4
 G=1-1/81+M@(S-3/81)-np.sum(r[3:]**2-1/81)-np.maximum(0,d*d-1/81).sum()
 return np.r_[G,r[3:],M,d]
for i in range(3):
 h=test(i,1,0)
 print('shape',i,h)
 for v in [0,1,1.5,2,2.01]:
    print('lam',v,(test(i,v,1.e-6)-h)[:7]*1e6)

