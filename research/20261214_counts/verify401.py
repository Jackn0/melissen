"""Self-contained certificate for min_T #{i: g_i(T) >= R(T)/160} = 401.
Only the count is proved here. The optimization implications are separate.
Run with Python 3.9+ in normal mode. All comparisons are integer comparisons.
"""
from functools import lru_cache

if not __debug__:
    raise SystemExit("Please remove -O")
D = 4096
K = 160
def gen(a,b,c,s):
    # Bend coefficient vectors in (1,x,x^2) where x=1/z.
    d=tuple(i+j+k+2*l for i,j,k,l in zip(a,b,c,s))
    if sum(d)>=K:
        return
    yield d
    for u,v in ((a,b),(b,c),(c,a)):
        yield from gen(u,v,d,tuple(i+j+k for i,j,k in zip(u,v,s)))

polys=list(gen((0,0,0),(1,0,0),(0,0,1),(0,1,0)))
assert len(polys)==104 and all(c>0 and a>=0 and b>=0 for a,b,c in polys)
@lru_cache(None)
def H(u):
    """Count the disks at a corner with z=u/D, excluding the incircle."""
    assert 0<=u<D
    def run(a,b,c):
        lhs=a*u*u+b*u*D+c*D*D
        rhs=K*u*u
        n=0
        while lhs<=rhs:
            n+=1
            lhs*=D*D
            rhs*=u*u
        return n
    return run(0,0,1)+2*sum(run(*p) for p in polys)

def upper(m):
    lo,hi=0,D
    while hi-lo>1:
        u=(lo+hi)//2
        if H(u)>m:
            hi=u
        else:
            lo=u
    assert hi<D and H(hi)>m and H(hi-1)<=m
    return hi

def verify():
    # If <=400 in total, the three corner counts sum to <=399.
    # Increase some of them to sum to 399, sort and upper bound each z_i.
    U=[upper(j) for j in range(400)]
    assert U==sorted(U)
    checked=0
    maximum=-1
    for i in range(399//3+1):
        for j in range(i,(399-i)//2+1):
            k=399-i-j
            a,b,c=U[i],U[j],U[k]
            score=a*b+b*c+c*a
            checked+=1
            assert score<D*D
            if score>maximum:
                maximum=score
                where=(i,j,k)
    print('side-gap addresses',len(polys))
    print('sorted triples',checked, 'max numerator',maximum,'at',where,'<',D*D)
    # Short independent witness: for all individual m a linear bound is
    # optional. The exhaustive integer checks above are the certificate.
    print('PASS every triangle has at least 401 disks at this threshold')
    abc=[32,33,33]
    counts=[]
    for i in range(3):
        a,b,c=abc[i:]+abc[:i]
        p=(a+b-c)*(a+c-b)
        q=4*b*c
        def test(u):
            return (D*D-u*u)**2*q-(D*D+u*u)**2*p
        lo,hi=(2412,2413) if a==32 else (2341,2342)
        assert test(lo)>0>test(hi)
        assert H(lo)==H(hi)
        counts.append(H(lo))
        print(f'side {a}: {lo}/{D} < z < {hi}/{D}, count {H(lo)}')
    assert sum(counts)+1==401
    print('PASS sides 32,33,33 have exactly 401 disks including the incircle')

if __name__=='__main__':
    verify()

