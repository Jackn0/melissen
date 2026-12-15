"""Additional wall-compatible edge estimates for every convex domain."""
from fractions import Fraction as F
from collections import Counter
from profile_gap import Poly, verify, H0, U0, ev, pieces

# Only the first 1/25 of the small-z price changes.
def patches(q):
    m=F(1,25)
    v0=F(108,1000)
    x=q*m
    yield x,v0+(ev(U0,m)-v0)*q,ev(H0,x),Poly.make(1)
    x=m+(F(1,2)-m)*q
    yield x,ev(U0,x),ev(H0,x),Poly.make(1)
    yield from list(pieces(q))[1:]

def proof():
    c=Counter();a=Counter();w=Counter()
    for i,(x,u,H,D) in enumerate(patches(Poly({(1,0):F(1)}))):
        L=3*u*D-H
        a.update(verify(L))
        if u:a.update(verify(u))
        w.update(verify(3*D*(H0[0]-2*u)-H))
        w.update(verify(H-D*(H0[0]-x)))
        for j,(y,v,_,_) in enumerate(patches(Poly({(0,1):F(1)}))):
            R=(x*x+y*y)*L**2-36*x**4*D**2*(u+v)**3
            if i==0:
                assert all(k>=2 for k,l in R)
                R=Poly({(k-2,l):a for (k,l),a in R.items()})
            c.update(verify(R))
    print('nonnegativity',sum(a.values()),sorted(a.items()))
    print('wall, root deficit',sum(w.values()),sorted(w.items()))
    print('edges',sum(c.values()),sorted(c.items()))
if __name__=='__main__':
    proof()
    assert F(6)*(F(1)-F(1,50))>4*(1+F(1,10**8))**2+F(9,4)-1
    assert F(144)*6/10**4<F(1,5)
    assert F(1,10**8*180*2*4)>F(1,10**12)
    assert (5+F(1,10**8))**2<36
    assert F(36,10**96)<F(9378673361,9375000000)-1
    print('covering and deficit constants passed')
    print('PASS')
