"""Optional LP witness generator. Exact checking is in triangle_verify.py."""
import scipy.optimize as so
import scipy.sparse as sp
from math import sqrt
import numpy as np,sys
from functools import lru_cache

def solve(n,span,s_num,t_num):
    # Integer mesh. The actual rho lower limit is eta+(1-eta)*span/n.
    s=s_num/1000; t=t_num/1000
    eta=2*s*s
    grid=range(n+1)
    states=[(v,u) for v in grid for u in range(v+span,n+1)]
    cols={};rhs=[];ids=[];js=[];X=[]
    def add(row,b=0):
        ids.extend([len(rhs)]*len(row));js.extend(i for i,v in row);X.extend(v for i,v in row);rhs.append(b)
    def var(k):return cols.setdefault(k,len(cols))
    wt={h:var(h) for h in range(1,n)}
    add([(i,1) for i in wt.values()],1)
    add([(i,-1) for i in wt.values()],-1)
    z={}
    def coord(i):v,u=i;return (u-v)/n,(u+v-n)/n
    unit=(0,n)
    @lru_cache(None)
    def limits(i,j,mi,mj):
        r,y=coord(i);R,Y=coord(j);y+=1;Y+=1
        def D(a,b):
            x=((1-s*b)*r+(1+s*a)*R)**2-((1-s*b)*y-(1+s*a)*Y)**2
            if x< -1e-10:raise ValueError(i,j,a,b,x)
            return sqrt(max(0,x))
        d=D(0,0)
        if i==unit and j==unit:return 1.,1.,2.
        if i==unit:
            B=D(1,0)
            return 1.,1-(D(1,R)-B)/R if mj else 1.,B
        if j==unit:
            A=D(0,1)
            return 1-(D(r,1)-A)/r if mi else 1.,1.,A
        a=r if mi else 0
        b=R if mj else 0
        p=D(a,0);q=D(0,b);ex=min(0,D(a,b)-p-q+d)/2
        return 1-(p-d+ex)/r,1-(q-d+ex)/R,d
    for h,p in wt.items():
        S=[i for i in states if i[0]<=h<=i[1]]
        for v,u in S:
            if v<h<u and u-v>span:
                z[(v,u),h]=p if (v,u)==unit else var(((v,u),h))
        for i in S:
            for j in S:
                mi=(i,h) in z
                mj=(j,h) in z
                if mi or mj:
                    a,b,d=limits(i,j,mi,mj)
                    row=[(p,-d)]
                    if mi:row.append((z[i,h],a))
                    if mj:row.append((z[j,h],b))
                    add(row)
    slack=var('slack')
    for i in states:
        v,u=i
        if u-v in (span,n):continue
        r=eta+(1-eta)*(u-v)/n
        B=s*(1+t*t);A=1-t*t-B
        P=2*(r*r-t*t)/(A+sqrt(A*A+4*B*(r*r-t*t)))
        row=[(z[i,h],-1) for h in wt if (i,h) in z]+[(slack,1)]
        add(row,-P)
    A=sp.coo_matrix((X,(ids,js)),shape=(len(rhs),len(cols))).tocsr()
    obj=np.zeros(len(cols));obj[slack]=-1
    bounds=[(0,None)]*len(cols);bounds[-1]=(None,None)
    res=so.linprog(obj,A_ub=A,b_ub=rhs,bounds=bounds,method='highs',options={'threads':1,'parallel':False})
    if not res.success:print(n,span,'failed',res.message);return
    print(n,span,s_num,t_num,len(cols),len(rhs),'slack',res.x[slack],np.round(res.x[:n-1],4),flush=True)
    if res.x[slack]<=0:return
    D=10**10
    P=[0]+[max(0,int(D*res.x[wt[h]])) for h in wt]+[0]
    P[P.index(max(P))]+=D-sum(P)
    with open(f'triangle_{n}_{span}_{s_num}_{t_num}.txt','w') as f:
        print(n,span,s_num,t_num,D,file=f)
        print(*P[1:-1],file=f)
        for i in states:
            if i[1]-i[0] in (n,span):continue
            print(*i,*(max(0,int(D*res.x[z[i,h]]*(1-10**-5))) if (i,h) in z else 0 for h in wt),file=f)
if __name__=='__main__':
    for a in sys.argv[1:]:solve(*map(int,a.split(',')))
