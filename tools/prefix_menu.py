#!/usr/bin/env python3
"""Greedy prefixes through 13 for rational side lengths, using T.FiniteValue.
Exact radical comparisons determine selection. Coordinates are rounded.
This companion is outside Lean's proof dependency graph.
"""
from fractions import Fraction as F
from decimal import Decimal as D, localcontext
from functools import cmp_to_key, lru_cache
from pathlib import Path
import argparse, json

# A polynomial in positive square roots, represented by a bit mask per monomial.
# The monomials need not be independent. Sign testing never assumes they are.
def add(p,q,c=1):
    r=dict(p)
    for i,b in q.items():r[i]=r.get(i,0)+b*c
    return {i:x for i,x in r.items() if x}

def mul(p,q,roots):
    r={}
    for i,x in p.items():
        for j,y in q.items():
            k=i&j
            u=x*y
            while k:
                b=k&-k
                u*=roots[b.bit_length()-1]
                k-=b
            r[i^j]=r.get(i^j,0)+u
    return {k:z for k,z in r.items() if z}

def sign(p,roots):
    m=max(p,default=0)
    if not m:
        x=p.get(0,0)
        return (x>0)-(x<0)
    u=m.bit_length()-1
    bit=1<<u
    a={k:x for k,x in p.items() if k<bit}
    b={k^bit:x for k,x in p.items() if k>=bit}
    x,y=sign(a,roots),sign(b,roots)
    if not x or x==y:return y
    if not y:return x
    return x*sign(add(mul(a,a,roots),mul(b,b,roots),-roots[u]),roots)

def entries():
    # i is the opposite vertex, j the chain level. f=0 means a stem,
    # f=1 or 2 a wing. The last number is the side offset.
    yield (-1,0,0,0)
    for i in range(3):
        for j in range(12):
            for f,b in ((0,0),(1,1),(1,2),(2,1),(2,2)):
                yield (i,j,f,b)

def half_angles(side):
    s=sum(side)/2
    if min(side)<=0 or s<=max(side):raise ValueError('require positive sides and strict triangle inequalities')
    for i,a in enumerate(side):
        b,c=side[(i+1)%3],side[(i+2)%3]
        v=(s-b)*(s-c)/(b*c)
        yield v,1-v

def order(side):
    # sin(theta/2)=sqrt(v), cos(theta/2)=sqrt(w).
    # t=cos(theta/2)/(1+sin(theta/2)), as in the Lean shape parameter.
    pairs=list(half_angles(side))
    @lru_cache(None)
    def form(i,j,f):
        # squared square-root parameter t^2 = cosine^2 / (1+sine)^2.
        if i<0:return F(1),{0:F(1)}
        roots=pairs[i]
        p={0:F(1),1:F(1)}
        q=dict(p)
        if f:q[2]=F(f)
        den=mul(q,q,roots)
        step=mul(p,p,roots)
        for _ in range(j):den=mul(step,den,roots)
        return roots[1]**(j+1),den
    @lru_cache(None)
    def compare(x,y):
        if x==y:return 0
        n,d=form(*x)
        m,e=form(*y)
        roots=pairs[max(0,x[0])]+pairs[max(0,y[0])]
        a={k:v*m for k,v in d.items()}
        b={k<<2:v*n for k,v in e.items()}
        return sign(add(a,b,-1),roots)
    return sorted(entries(),key=cmp_to_key(lambda x,y:compare(x[:3],y[:3]))),compare

def dec(x):
    return D(x.numerator)/D(x.denominator)

def pi():
    def atan(k):
        g=D(1)/k
        x,t,a=g,D(0),1
        while True:
            z=t+x/a
            if t==z:return z
            t=z;x*=-g*g;a+=2
    return 16*atan(5)-4*atan(239)

def construct(side,n,digits=28):
    a,b,c=side
    if not 1<=n<=13 or digits<4:raise ValueError('N must be 1..13 and digits >= 4')
    labels,compare=order(side)
    s=sum(side)/2
    P=dec(2*s)
    area=dec(s*(s-a)*(s-b)*(s-c)).sqrt()
    R=area/dec(s)
    vertices=[(D(0),D(0)),(dec(c),D(0)),(dec((b*b+c*c-a*a)/(2*c)),2*area/dec(c))]
    center=tuple(sum(dec(u)*v[h] for u,v in zip(side,vertices))/P for h in (0,1))
    normals=[]
    for i,d in enumerate(side):
        x,y=vertices[(i+1)%3];u,v=vertices[(i+2)%3]
        normals.append(((v-y)/dec(d),(x-u)/dec(d)))
    t=[dec(y).sqrt()/(1+dec(x).sqrt()) for x,y in half_angles(side)]
    discs=[]
    for i,j,f,k in labels[:n]:
        if i<0:discs.append((*center,R));continue
        u=t[i]**(2*j)
        if f:
            z=t[i]/(1+f*t[i])
            r=u*z*z;anchor=u-u*(z/t[i])*(1-t[i]*t[i])
        else:
            r=u*t[i]*t[i];anchor=r
        normal=normals[(i+k)%3]
        x,y=(vertices[i][h]+anchor*(center[h]-vertices[i][h])+R*(anchor-r)*normal[h] for h in (0,1))
        discs.append((x,y,R*r))
    # Separate diagnostic on unrounded internal coordinates.
    slack=dec(max(side))*D(10)**(-digits-4)
    for j,(x,y,r) in enumerate(discs):
        if r<=0:raise ArithmeticError('nonpositive radius')
        for i,(dx,dy) in enumerate(normals):
            u,v=vertices[(i+1)%3]
            if (u-x)*dx+(v-y)*dy+slack<r:raise ArithmeticError('wall clearance')
        for u,v,w in discs[:j]:
            if ((x-u)**2+(y-v)**2).sqrt()+slack<r+w:raise ArithmeticError('pair clearance')
    fmt=lambda x:format(x,f'.{digits}g')
    return {'sides':[str(a),str(b),str(c)],'n':n,
      'selection':'exact for rational side lengths, fixed order for equality',
      'display_significant_digits':digits,
      'vertices':[[fmt(t) for t in v] for v in vertices],
      'circles':[dict(rank=i+1,tag=labels[i],x=fmt(x),y=fmt(y),r=fmt(r),
        tied_to_previous=(i>0 and compare(labels[i-1][:3],labels[i][:3])==0))
        for i,(x,y,r) in enumerate(discs)],
      'sum_r_squared':fmt(sum(r*r for x,y,r in discs)),
      'greedy_area':fmt(pi()*sum(r*r for x,y,r in discs))}

def solve(s,n,digits=28):
    sides=list(map(F,s))
    with localcontext() as ctx:
        ctx.prec=digits+60+4*max(max(len(str(v.numerator)),len(str(v.denominator))) for v in sides)
        return construct(sides,n,digits)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('sides',nargs=3,help='positive integers, decimals, or fractions')
    p.add_argument('n',type=int)
    p.add_argument('--digits',type=int,default=28)
    p.add_argument('--svg',type=Path)
    x=p.parse_args()
    result=solve(x.sides,x.n,x.digits)
    if x.svg:
        pts=[tuple(map(D,v)) for v in result['vertices']]
        left=min(u for u,v in pts);right=max(u for u,v in pts)
        height=max(v for u,v in pts);width=right-left
        m=max(width,height)/36
        s=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{left-m} {-height-m} {width+2*m} {height+2*m}">',
           '<title>Melissen greedy prefix</title>',
           '<polygon points="'+' '.join(f'{u},{-v}' for u,v in pts)+f'" fill="#F2F4F1" stroke="#152C3A" stroke-width="{m/10}"/>']
        for a in result['circles']:
            r=D(a['r']);y=-D(a['y']);u=a['x'];j=a['rank']
            color=['#125D73','#258C82','#DF8A44','#5781A6'][(j-1)%4]
            s+=[f'<circle cx="{u}" cy="{y}" r="{r}" fill="{color}"/>',
                f'<text x="{u}" y="{y+r/5}" font-family="sans-serif" text-anchor="middle" font-size="{r*D("0.66")}" fill="white">{j}</text>']
        x.svg.write_text('\n'.join(s+['</svg>'])+'\n')
    print(json.dumps(result,indent=2))
