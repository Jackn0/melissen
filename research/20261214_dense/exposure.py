"""Compare the interpolated tent calculation with direct normal equations."""
from fractions import Fraction as Q
from math import isqrt
from itertools import combinations
from variation import build, gains

def require(b):
    if not b:raise ArithmeticError("inconsistent variation")

def response(nodes,u):
    def B(z):return 2*min(z*(1-u),u*(2-z))
    speed={(1,0,1):Q(0),(1,2,1):Q(0)}
    area=Q(0)
    for p,tri in nodes:
        k,X,Y=p
        s=isqrt(sum(a[0]*b[0] for a,b in combinations(tri,2)))
        f=sum(a[0]*speed[a]*Q(s+sum(b[0] for b in tri)-a[0],k*s)
              for a in tri if a[0])
        if Y==1:
            left,right=sorted([a for a in tri if a[0]],key=lambda a: Q(a[1],a[0]))
            m,n=isqrt(left[0]),isqrt(right[0])
            x=Q(left[1],left[0]);y=Q(right[1],right[0]);z=Q(X,k)
            require(z==(m*x+n*y)/(m+n) and y-x==Q(2,m*n))
            b=B(z)-(m*B(x)+n*B(y))/(m+n)
            require(b>=0)
            area+=b/(m*n)
            f+=Q(m*m+m*n+n*n,2)*b
        require(f>=0)
        speed[p]=f
    require(area<=4*u*(1-u))
    if any(Y==1 and Q(X,2*k)==u for (k,X,Y),_ in nodes):
        require(area==4*u*(1-u))
    return {p:2*speed[p]/p[0]**2 for p,_ in nodes}

def test():
    for K,extra in [(128,True),(384,False)]:
        nodes=build(K)
        vals={Q(1,137),Q(1,7),Q(1,4),Q(1,3),Q(1,2),Q(6,7),Q(29,73)}
        if extra:vals.update(Q(X,2*k) for (k,X,Y),_ in nodes if Y==1)
        for u in sorted(vals):
            first=dict(gains(nodes,u))
            second=response(nodes,u)
            require(first==second)
        print('PASS tent expansion',K,len(vals),'phases',len(nodes)*len(vals),'derivatives')
if __name__=='__main__':test()
