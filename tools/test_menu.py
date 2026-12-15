"""Independent numerical and exact identities for the standalone companion."""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from itertools import permutations
from prefix_menu import solve, order, half_angles, dec, sign, pi


def check(z):
    s=list(map(F,z))
    tags,c=order(s)
    assert len(tags)==len(set(tags))==181
    sides=list(map(dec,s))
    p=sum(sides)/2
    a=[]
    for i,u in enumerate(sides):
        v,w=sides[(i+1)%3],sides[(i+2)%3]
        sin=((p-v)*(p-w)/(v*w)).sqrt()
        a.append(((1-sin)/(1+sin)).sqrt())
    def val(e):
        i,j,f,b=e
        if i<0:return D(1)
        t=a[i]
        return t**(2*j)*(t/(1+f*t))**2
    for l,r in zip(tags,tags[1:]):
        step=c(l[:3],r[:3])
        assert step in (-1,0)
        assert step==-c(r[:3],l[:3])
        u,v=val(l),val(r)
        assert u+max(u,v)*D('1E-75')>=v
        if not step:assert abs(u-v)<=max(u,v)*D('1E-75')
    result=solve(z,13,55)
    assert [tuple(v['tag']) for v in result['circles']]==tags[:13]
    R=((p-sides[0])*(p-sides[1])*(p-sides[2])/p).sqrt()
    actual=D(result['greedy_area'])
    predicted=pi()*R**2*sum(val(t)**2 for t in tags[:13])
    assert abs(predicted-actual)<actual*D('1E-53')
    print('ok',*z,'exact adjacent ties',sum(c(l[:3],r[:3])==0 for l,r in zip(tags,tags[1:])),flush=True)
    return [D(x['r']) for x in result['circles']]

def run():
    assert sign({1:F(1),2:-F(1)},(F(2),F(2)))==0
    assert sign({1:F(2),2:-F(1)},(F(2),F(8)))==0
    assert sign({3:F(1),0:-F(6)},(F(3),F(12)))==0
    assert str(pi()).startswith('3.14159265358979323846264338327950288419716939937510')
    a=check([3,4,5])
    for q in list(permutations([3,4,5]))[1:]:assert check(q)==a
    assert check(['3/8','1/2','5/8'])[0]==D(1)/8
    b=check([1,1,1]);assert b[1]==b[2]==b[3]
    values=[[2,3,4],[2,2,'3.9999999999999999999999999999999999'],['1/1000000',1,1],
        [119,120,120],[5,5,6],[5,6,8],['7/4','9/8','13/8'],[3,4,6]]
    for v in values:check(v)
    for n in range(1,14):
        t=solve([3,4,5],n,34)
        assert all(abs(D(z['r'])-a[j])<D('1E-33') for j,z in enumerate(t['circles']))
    for sides,n in [([0,2,2],1),([1,2,3],4),([1,2,4],7),([3,4,5],14),([3,4,5],0)]:
        try:solve(sides,n)
        except ValueError:continue
        raise ValueError('invalid input accepted')
    print('PASS 16 triangles, all 13 prefix lengths, 3 exact dependencies of radicals, 5 invalid inputs')
if __name__=='__main__':
    with localcontext() as ctx:
        ctx.prec=160
        run()
