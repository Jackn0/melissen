"""Exact-arithmetic checks for the optional constructor and reader."""
from itertools import product, permutations
from copy import deepcopy
from pathlib import Path
from collections import Counter
from decimal import Decimal,localcontext
from fractions import Fraction as Q
import random, json, sys
import solve
from solve import Triangle,construct,describe,read,verify,Field

if not __debug__:sys.exit('Enable assertions')
here=Path(__file__).resolve().parent
counts=Counter()
def rejects(call):
    try:call()
    except (ValueError,TypeError,ArithmeticError):
        counts['rejections']+=1
        return
    raise AssertionError('an invalid value was accepted')
def evaluate(f,z):
    return sum(Decimal(q.numerator)/q.denominator*Decimal(p).sqrt() for q,p in zip(z.a,f.products))
def fields():
    f=Field([Q(2),Q(3),Q(7),Q(6),Q(42),Q(2,3),Q(11**2,17**2)])
    assert f.size==8
    assert f.sqrt(Q(2))*f.sqrt(Q(3))==f.sqrt(Q(6))
    assert f.sqrt(Q(11**2,17**2))==Q(11,17)
    rejects(lambda: 1/f(0))
    # Real signs in cases where doubles can no longer distinguish the two terms.
    x=f.sqrt(Q(2))
    a,b=1,0
    for k in range(1,1025):
        a,b=a+2*b,a+b
        u=a-b*x
        assert (u>0)==(k%2==0) and u!=0
        assert u*(a+b*x)==(-1)**k
        counts['Pell_signs']+=1
    rng=random.Random(444)
    with localcontext() as c:
        c.prec=95
        for _ in range(1500):
            vals=[f.decode([str(Q(rng.randrange(-100,101),rng.randrange(1,29))) for _ in range(8)]) for j in [0,1]]
            a,b=vals
            assert (a<b)==(evaluate(f,a)<evaluate(f,b))
            assert (a/b)*b==a and b*(1/b)==1
            counts['field_identities']+=1
    print('field tests',dict(counts),flush=True)

def check(s,n):
    T=Triangle(s)
    discs=construct(T,n)
    value=verify(T,discs)
    assert all(a[2]>=b[2] for a,b in zip(discs,discs[1:]))
    assert T.field.size in [1,2,4,8]
    counts['triangles']+=1
    counts['prefixes']+=n
    counts['dimension_'+str(T.field.size)]+=1
    return T,discs,value

def regression():
    for a,b,c in product(range(1,11),repeat=3):
        if max(a,b,c)*2>=a+b+c:continue
        check([a,b,c],6)
    epsilon=Q(1,10**80)
    for s in [[Q(1),Q(1),epsilon],[1,1,2-epsilon],[1,1+epsilon,1-epsilon],[1,2,3-epsilon]]:
        for n in range(1,7):check(s,n)
    for s in [['4.2','2.5','3.9'],['11/2','16/3','7/4'],['1.23456789','2','2.00000000000000001'],[3,4,5],[6,6,6],[13,14,15],[1,3,3]]:
        for n in range(1,7):
            T,d,v=check(s,n)
            packed=describe(T,d)
            U,r,w=read(json.loads(json.dumps(packed)))
            assert packed==describe(U,r) and v.coords()==w.coords()
            k=Q(17,21)
            L,b,y=check([Q(q)*k for q in s],n)
            assert T.field.base==L.field.base
            assert y.coords()==(v*(k*k)).coords()
            assert all((x*k).coords()==z.coords() for a,c in zip(d,b) for x,z in zip(a,c))
            counts['scaled_roundtrips']+=1
    # Change coordinates by reflecting in the symmetry axis. Use no constructor.
    T,d,v=read(json.loads((here/'equilateral.json').read_text()))
    assert v==Q(29,2)-6*T.field.sqrt(Q(3))
    assert d[4][2]==d[5][2]==T.field.sqrt(Q(3))-Q(3,2)
    orig=describe(T,d)
    reflected=[(6-x,y,r) for x,y,r in d]
    other=describe(T,reflected)
    assert orig!=other and other['area_over_pi']==orig['area_over_pi']
    solve.construct=lambda *args: (_ for _ in ()).throw(AssertionError('reader called constructor'))
    read(other)
    ok=0
    for p in permutations(d):
        try:verify(T,p)
        except ValueError:continue
        ok+=1
    # The three corner discs and the two side discs can separately be permuted.
    assert ok==12
    print('all 720 orders of one optimum have identical final area, accepted greedy orders',ok,flush=True)
    for key in ['x','y','r']:
        bad=deepcopy(orig)
        bad['discs'][0][key][0]=str(Q(bad['discs'][0][key][0])+epsilon)
        rejects(lambda:read(bad))
    for key in ['area_over_pi','radicands']:
        bad=deepcopy(orig);bad[key][0]='999'
        rejects(lambda:read(bad))
    for key in ['n','sides','discs']:
        bad=deepcopy(orig)
        bad[key]=7 if key=='n' else bad[key][:-1]
        rejects(lambda:read(bad))
    bad=deepcopy(orig);bad['discs'].reverse()
    rejects(lambda:read(bad))
    for s in [[1,2,3],[0,1,1],[-1,2,3],[1,1,3],['bogus',2,3],[1.0,2,2]]:rejects(lambda:Triangle(s))
    for n in [0,7,-1,True]:rejects(lambda:construct(T,n))
    print('PASS exact rational constructor and verifier',dict(counts))
if __name__=='__main__':
    fields()
    regression()

