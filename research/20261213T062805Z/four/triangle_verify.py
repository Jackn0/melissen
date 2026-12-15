"""Exact stand-alone verification for the triangle lane witnesses."""
import sys

def require(q,data):
    if not q:raise ArithmeticError(data)

def certify(path):
    with open(path) as file:lines=[tuple(map(int,row.split())) for row in file]
    (n,b,S,T,D),P=lines[:2]
    require(0<b<n and 0<S<=240 and 0<T<=480 and D>0,(n,b,S,T,D))
    require(1000*T*n>=2*S*S*n+(10**6-2*S*S)*b,'minimal radius')
    require(len(P)==n-1 and min(P)>=0 and sum(P)==D,P)
    states=[(v,u) for v in range(n+1) for u in range(v+b,n+1)]
    Z={}
    rows=iter(lines[2:])
    m=1000
    B=S*(m*m+T*T)
    A=m**3-m*T*T-B
    require(A>0 and A*A>=4*B*m*T*T,'threshold inversion convex')
    for v,u in states:
        r=u-v
        if r==n:Z[v,u]=P
        elif r==b:Z[v,u]=(0,)*(n-1)
        else:
            i,j,*z=next(rows)
            require((i,j)==(v,u) and len(z)==n-1 and min(z)>=0,(i,j,z))
            require(all(q==0 for h,q in enumerate(z,1) if not v<h<u),(i,j,z))
            Z[v,u]=z
        z=sum(Z[v,u])
        require((A*z*D+B*z*z+m*T*T*D*D)*m*n*n >= (2*S*S*n+(m*m-2*S*S)*r)**2*D*D,(v,u,'threshold'))
    require(next(rows,None) is None,'extra row')
    total=0
    for h,p in enumerate(P,1):
        H=[i for i in states if i[0]<=h<=i[1]]
        for i in H:
            z=Z[i][h-1]
            r=i[1]-i[0];y=sum(i)
            require(n*z<=r*p,(h,i,'z bound'))
            for k in H:
                w=Z[k][h-1]
                R=k[1]-k[0];Y=sum(k)
                # The affine slope enters the norm and the right hand side.
                # Check both endpoints of [0,S/1000].
                for a in (0,S):
                    if r==R==n:continue # exact via unit-length tangent
                    l=m*p-a*w
                    u=m*p+a*z
                    require((m*n*(z+w))**2+(l*y-u*Y)**2<=(l*r+u*R)**2,(h,i,k,a,z,w))
                total+=1
    print('PASS',n,b,'sin<=',S,'/1000','threshold>=',T,'/1000','lanes',sum(p>0 for p in P),'vertices',len(states),'ordered pairs',total)
if __name__=='__main__':
    for path in sys.argv[1:]:certify(path)
