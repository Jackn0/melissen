"""Exact first variations of the flat tangent-pair pocket with a bent lid."""
from fractions import Fraction as Q
from math import isqrt
from itertools import combinations
import sys

def build(K):
    # curvatures and curvature times oriented centres
    w=(0,0,-1)
    left=(1,0,1)
    right=(1,2,1)
    nodes=[]
    def visit(tri,prev=None):
        if prev is None:
            new=(4,4,1)
        else:
            new=tuple(2*sum(v[i] for v in tri)-prev[i] for i in range(3))
        if new[0]>K: return
        nodes.append((new,tri))
        for i,p in enumerate(tri):
            visit(tri[:i]+(new,)+tri[i+1:],p)
    visit((left,right,w))
    return nodes

def solve(rows):
    A=[list(map(Q,row)) for row in rows]
    for j in range(3):
        k=next(k for k in range(j,3) if A[k][j])
        A[k],A[j]=A[j],A[k]
        A[j]=[v/A[j][j] for v in A[j]]
        for k in range(3):
            if k!=j: A[k]=[v-A[k][j]*w for v,w in zip(A[k],A[j])]
    return tuple(row[-1] for row in A)

def circle(p):
    k,X,Y=p
    return Q(X,k),Q(Y,k),Q(1,k)

def gains(nodes,u):
    vel={(1,0,1):(0,0,0),(1,2,1):(0,0,0)}
    for p,tri in nodes:
        x,y,r=circle(p)
        rows=[]
        for h in tri:
            if h[0]==0:
                assert y==r
                bump=2*min(x*(1-u),u*(2-x))
                rows.append((0,1,-1,-bump))
            else:
                a,b,c=circle(h)
                assert (x-a)**2+(y-b)**2==(r+c)**2
                da,db,dc=vel[h]
                rows.append((x-a,y-b,-(r+c),(x-a)*da+(y-b)*db+(r+c)*dc))
        vel[p]=solve(rows)
        yield p,2*r*vel[p][2]

def test(K):
    nodes=build(K)
    phases=sorted((Q(x,2*k),k) for (k,x,y),_ in nodes if y==1)
    knots=sorted(set([K]+[p[0] for p,_ in nodes]))
    print('nodes',len(nodes),'phases',len(phases),'knots',len(knots))
    worst=None
    for u,k0 in phases:
        sums={}
        for p,g in gains(nodes,u):
            k=p[0]
            sums[k]=sums.get(k,Q(0))+max(g,0)
        n=0
        val=Q(1)
        for k in sorted(sums):
            val+=2*sum(Q(1,k*k) for p,_ in nodes if p[0]==k)
            n+=2*sum(1 for p,_ in nodes if p[0]==k)
            if k<k0: continue
            P=val-Q(1+n,k*k)
            gain=sum(v for i,v in sums.items() if i<=k)
            margin=P-gain/(u*(1-u))
            worst=min(worst or (margin,u,k),(margin,u,k))
    print('worst',float(worst[0]),'phase',worst[1],'at',worst[2])
if __name__=='__main__': test(int(sys.argv[1]) if len(sys.argv)>1 else 128)
