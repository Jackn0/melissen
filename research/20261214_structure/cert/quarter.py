"""Wall residue near a single cap. Exact integer endpoints throughout."""
from verify import wall, Jet, one, Q, lo, I, t, const
from collections import Counter

def check(k):
    st = Counter()
    def g(v):
        return wall(v, k) - (v-t)/1000000
    def visit(a,b,h):
        f=g(Jet(I(a,b),one))
        if f.r.l >= 0:
            st['interval'] += 1
            return
        if f.x.l >= 0 and ((a==lo and k==0) or g(Jet(I(a))).r.l>=0):
            st['increasing'] += 1
            return
        if f.x.h <= 0 and g(Jet(I(b))).r.l>=0:
            st['decreasing'] += 1
            return
        if h>44: raise ArithmeticError((a/Q,b/Q,f.r,f.x))
        p=(a+b)//2
        visit(a,p,h+1)
        visit(p,b,h+1)
    visit(lo,49*Q//64,0)
    print('OK 1/4', k, dict(st))

if __name__ == '__main__':
    for k in (0,1): check(k)
