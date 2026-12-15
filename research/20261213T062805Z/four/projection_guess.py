import scipy.optimize as so
import scipy.sparse as sp
import numpy as np,sys,itertools
def solve(n,span):
    # y+r=u, y-r=v, units [-1,1], integer [0,n]
    grid=range(n+1)
    states=[(v,u) for v in grid for u in range(v+span,n+1)]
    j=0;cols={};rhs=[];ids=[];js=[];X=[]
    def add(row,b=0):
        ids.extend([len(rhs)]*len(row));js.extend(i for i,v in row);X.extend(v for i,v in row);rhs.append(b)
    def var(k):
        return cols.setdefault(k,len(cols))
    wt={h:var(h) for h in range(1,n)}
    add([(i,1) for i in wt.values()],1)
    add([(i,-1) for i in wt.values()],-1)
    z={}
    for h,p in wt.items():
        S=[i for i in states if i[0]<=h<=i[1]]
        for v,u in S:
            if v<h<u:
                z[(v,u),h]=var(((v,u),h))
        for idx,i in enumerate(S):
            for k in S[idx:]:
                row=[(z[v,h],1) for v in (i,k) if (v,h) in z]
                if row:
                    d=2*np.sqrt((i[1]-k[0])*(k[1]-i[0]))/n
                    add(row+[(p,-d)])
    slack=var('slack')
    for i in states:
        v,u=i
        if u-v==span:continue
        P=((u-v)**2-span**2)/(n*n-span**2)
        row=[(z[i,h],-1) for h in wt if (i,h) in z]
        if u-v<n:row.append((slack,1))
        add(row,-P)
    A=sp.coo_matrix((X,(ids,js)),shape=(len(rhs),len(cols))).tocsr()
    obj=np.zeros(len(cols));obj[slack]=-1
    bounds=[(0,None)]*len(cols);bounds[-1]=(None,None)
    res=so.linprog(obj,A_ub=A,b_ub=rhs,bounds=bounds,method='highs',options={'threads':1,'parallel':False})
    if not res.success:print(n,span,'failed',res.message);return
    print(n,span,len(cols),len(rhs),'slack',res.x[slack],np.round(res.x[:n-1],4),flush=True)
    if res.x[slack]<=0:return
    D=10**10
    P=[0]+[max(0,int(D*res.x[wt[h]])) for h in wt]+[0]
    P[P.index(max(P))]+=D-sum(P)
    with open(f'projection_{n}_{span}.txt','w') as f:
        print(n,span,D,file=f)
        print(*P[1:-1],file=f)
        for i in states:
            if i[1]-i[0] in (n,span):continue
            print(*i,*(max(0,int(D*res.x[z[i,h]]*(1-10**-5))) if (i,h) in z else 0 for h in wt),file=f)
if __name__=='__main__':
    for a in sys.argv[1:]:solve(*map(int,a.split(',')))
