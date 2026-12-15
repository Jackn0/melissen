"""Integer-only proof of multiline projection for strips, independent of scipy."""
import sys
from itertools import combinations_with_replacement
def require(q,data):
    if not q:raise ArithmeticError(data)

def certify(path):
    with open(path) as file:
        lines=[tuple(map(int,row.split())) for row in file]
    (n,b,D),P=lines[:2]
    require(0<b<n and 4*b>=n and D>0,(n,b,D))
    require(len(P)==n-1 and min(P)>=0 and sum(P)==D,P)
    states=[(v,u) for v in range(n+1) for u in range(v+b,n+1)]
    Z={}
    rows=iter(lines[2:])
    min_slack=D*(n*n-b*b)
    for v,u in states:
        if u-v==n:Z[v,u]=P
        elif u-v==b:Z[v,u]=(0,)*(n-1)
        else:
            i,j,*z=next(rows)
            require((i,j)==(v,u) and len(z)==n-1 and min(z)>=0,(i,j,z))
            require(all(q==0 for h,q in enumerate(z,1) if not v<h<u),(i,j,z))
            Z[v,u]=z
        slack=sum(Z[v,u])*(n*n-b*b)-D*((u-v)**2-b*b)
        require(slack>=0,(v,u,slack))
        if b<u-v<n:min_slack=min(min_slack,slack)
    require(next(rows,None) is None,'extra row')
    total=0
    for h,p in enumerate(P,1):
        S=[i for i in states if i[0]<=h<=i[1]]
        for i,k in combinations_with_replacement(S,2):
            z=Z[i][h-1];w=Z[k][h-1]
            require(n*n*(z+w)**2<=4*p*p*(i[1]-k[0])*(k[1]-i[0]),(h,i,k,z,w))
            total+=1
    print('PASS',n,b,'lanes',sum(p>0 for p in P),'vertices',len(states),'pairs',total,'slack >=',min_slack*10**6//(D*(n*n-b*b)),'/10^6')
if __name__=='__main__':
    for path in sys.argv[1:]:certify(path)
