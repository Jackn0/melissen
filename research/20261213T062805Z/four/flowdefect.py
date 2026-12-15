"""Bernstein certificate for the oriented-edge perimeter deficit constant.
Coordinates x,y are nonnegative, homogenized at infinity.
Run with Python 3 and its standard library.
"""
from collections import Counter
from math import comb, factorial

def polynomial():
    def add(*terms):
        out = Counter()
        for term in terms:
            for ij,c in term.items():
                out[ij]+=c
        return dict(out)
    def mul(*terms):
        result={(0,0):1}
        for factor in terms:
            if type(factor)==int:
                factor={(0,0):factor}
            prod=Counter()
            for (i,j),c in result.items():
                for (k,l),d in factor.items():
                    prod[i+k,j+l]+=c*d
            result=dict(prod)
        return result
    one={(0,0):1}; x={(1,0):1}; y={(0,1):1}
    B=161; D=460; ETA=803
    u=add(mul(1000,one),mul(B,x));v=add(mul(1000,one),mul(B,y))
    first=add(mul(x,u),mul(3*D,one))
    second=add(mul(4,u,v),mul(3*D,x,v),mul(3*D,y,u))
    poly=add(mul(27000,add(mul(x,x),mul(y,y)),first,first,u,v,v,v),
             mul(-ETA,x,x,second,second,second))
    return poly

def initial(poly):
    n=max(i for i,j in poly);m=max(j for i,j in poly)
    assert (n,m)==(7,5)
    return [[poly.get((i,j),0)*(factorial(n)//comb(n,i))*(factorial(m)//comb(m,j))
             for j in range(m+1)] for i in range(n+1)]

def halves(a):
    out=[[],[]]
    for row in a:
        d=list(row);left=[];right=[]
        while d:
            left.append(d[0]<<(len(d)-1))
            right.append(d[-1]<<(len(d)-1))
            d=[t+u for t,u in zip(d,d[1:])]
        out[0].append(left)
        out[1].append(right[::-1])
    return out[0],out[1]

def trans(a):return list(zip(*a))
def prove(a,depth=0):
    if min(map(min,a))>=0:return Counter({depth:1})
    if depth>=16:raise ArithmeticError("uncertified")
    out=Counter()
    for x in halves(a):
        for y in halves(trans(x)):
            out.update(prove(trans(y),depth+1))
    return out

if __name__=='__main__':
    p=polynomial();t=prove(initial(p))
    assert sum(4**(16-i)*v for i,v in t.items())==4**16
    print("b=161/1000 d=460/1000 eta=803/1000")
    print("Control polynomial degree (7,5); nonzero terms",sum(v!=0 for v in p.values()))
    print("Bernstein leaves by depth",sorted(t.items()))
    print("PASS: leaves",sum(t.values()),"max depth",max(t))
