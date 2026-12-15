#!/usr/bin/env python3
"""Independent verifier of a proposed strict improvement over greedy.

The input uses the same "input"/"disks" keys as a layout, with exact rationals.
The program imports neither the greedy solver nor its certificate verifier.
"""
from argparse import ArgumentParser
from fractions import Fraction as Q
from heapq import heappop, heappush
import json
from math import isqrt
from pathlib import Path
import sys

def require(condition, reason):
    if not condition:
        raise ValueError(reason)

def rational(x):
    require(type(x) in (int,str), "Rationals must be given as integers, decimal text or p/q")
    return Q(x)

def root(x, unit):
    """floor(unit * sqrt(x)) and an outward upper bound."""
    num=x.numerator*unit*unit
    k=isqrt(num//x.denominator)
    return (k,k+int(k*k*x.denominator<num))

def ceil(a,b):
    return -((-a)//b)

def sqrt_ge(k,w,b):
    """Does k sqrt(w) >= b hold, for w>0?"""
    if k<0:
        return b<=0 and k*k*w<=b*b
    return b<=0 or k*k*w>=b*b

def setup(source,unit):
    require(isinstance(source,dict) and set(source) in ({"vertices"},{"sides"}),"Choose three sides or three vertices")
    require(type(next(iter(source.values()))) is list, "Expected an array of sides or vertex coordinates")
    if "sides" in source:
        a,b,c=map(rational,source["sides"])
        require(min(a,b,c)>0 and abs(a-b)<c<a+b,"Invalid triangle sides")
        s=(a+b+c)/2
        r2=(s-a)*(s-b)*(s-c)/s
        R2=(r2,r2)
        u=(b*b+c*c-a*a)/(2*c)
        w=b*b-u*u
        squared=(a*a,b*b,c*c)
        def inside(x,y,r):
            return y>=r and sqrt_ge(x,w,b*r+u*y) and sqrt_ge(c-x,w,a*r-(u-c)*y)
    else:
        flat=list(map(rational,source["vertices"]))
        require(len(flat)==6,"Need six coordinates")
        pts=list(zip(flat[::2],flat[1::2]))
        sides=[(pts[(i+1)%3],pts[(i+2)%3]) for i in range(3)]
        def det(A,B,p):
            return (B[0]-A[0])*(p[1]-A[1])-(B[1]-A[1])*(p[0]-A[0])
        area2=det(*pts)
        require(area2!=0,"Collinear vertices")
        squared=[(A[0]-B[0])**2+(A[1]-B[1])**2 for A,B in sides]
        size=max(squared)
        lo,hi=map(sum,zip(*(root(v/size,unit) for v in squared)))
        R2=(area2**2*unit**2/(size*hi**2),area2**2*unit**2/(size*lo**2))
        def inside(x,y,r):
            for (A,B),v in zip(sides,squared):
                d=det(A,B,(x,y))
                if d*area2<0 or d*d<v*r*r:
                    return False
            return True
    ratios=[]
    for k,a2 in enumerate(squared):
        b2,c2=squared[k-1],squared[k-2]
        sign=b2+c2-a2
        low,high=root(sign*sign/(4*b2*c2),unit)
        if sign<0:
            low,high=-high,-low
        # s=sin(A/2), q=(1-s)/(1+s). Bound s using cos(A).
        slo=root(Q(unit-high,2*unit),unit)[0]
        shi=root(Q(unit-low,2*unit),unit)[1]
        require(0<=slo<=shi<=unit,"Half angle interval out of range")
        ratios.append(((unit-shi)*unit//(unit+shi),ceil((unit-slo)*unit,unit+slo)))
    return inside,R2,ratios

def sum_squares(n,unit,ratios,upper):
    """Use only direct radii and integer square roots. The incircle is one unit."""
    if n==1:return unit**2
    div=ceil if upper else lambda a,b:a//b
    def den_root(v):
        w=isqrt(v)
        return w if upper or w*w==v else w+1
    # mode 0 is a wedge. Its data are the radius ratio and outer disk.
    # mode 1 is a tangent triple. Zero in position 0 encodes a wall.
    heap=[]
    def wedge(q,b):
        r=div(q*b,unit)
        heappush(heap,(-r,0,q,b,0))
    def triple(x,y,z):
        if y==0 or z==0:
            r=0
        elif x==0:
            r=div(y*z,y+z+2*den_root(y*z))
        else:
            p=x*y*z
            r=div(p,x*y+y*z+z*x+2*den_root(p*(x+y+z)))
        heappush(heap,(-r,1,x,y,z))
    for pair in ratios:
        wedge(pair[int(upper)],unit)
    total=unit**2
    for j in range(1,n):
        minus,mode,x,y,z=heappop(heap)
        r=-minus
        total+=r*r
        if j+1==n:break
        if mode==0:
            wedge(x,r)
            triple(0,y,r)
            triple(0,y,r)
        else:
            triple(x,y,r)
            triple(y,z,r)
            triple(x,z,r)
    return total

def audit(data,digits=60,factor=Q(1)):
    require(type(digits) is int and digits>=1,"digits must be positive")
    require(factor>0,"nonpositive factor")
    unit=10**digits
    source=data["input"];rows=data["disks"]
    require(type(rows) is list and len(rows)>0,"No disks")
    n=len(rows)
    require(type(data.get("n",n)) is int and n==data.get("n",n),"Count mismatch")
    inside,R2,ratios=setup(source,unit)
    prior=[];score=Q()
    for i,row in enumerate(rows):
        x,y,r=(rational(row[name]) for name in ("x","y","r"))
        r*=factor
        require(r>0,f"Disk {i} has nonpositive radius")
        require(inside(x,y,r),f"Disk {i} crosses a wall")
        for j,(u,v,s) in enumerate(prior):
            require((x-u)**2+(y-v)**2>=(r+s)**2,f"Overlapping disks {j} and {i}")
        score+=r*r
        prior.append((x,y,r))
    lo=R2[0]*sum_squares(n,unit,ratios,False)/unit**2
    hi=R2[1]*sum_squares(n,unit,ratios,True)/unit**2
    require(0<lo<=hi,"Bad interval")
    status="strict_counterexample" if score>hi else ("no_strict_gain" if score<=lo else "inconclusive")
    return dict(status=status,n=n,feasible=True,all_pairs=n*(n-1)//2,all_walls=3*n,
                radius_factor=str(factor),digits=digits,score_unit="area divided by pi",
                candidate_sum_r2=str(score),greedy_sum_r2=[str(lo),str(hi)],
                certified_gain_lower=str(score-hi))

def read(path):
    return json.loads(path.read_text(encoding="utf-8"),parse_float=str)

def main():
    ap=ArgumentParser(description=__doc__)
    ap.add_argument("layout",type=Path)
    ap.add_argument("--digits",type=int,default=60)
    ap.add_argument("--witness",type=Path,help="apply only rational_radius_factor from a certificate")
    args=ap.parse_args()
    try:
        factor=rational(read(args.witness)["rational_radius_factor"]) if args.witness else Q(1)
        result=audit(read(args.layout),args.digits,factor)
    except (OSError,ValueError,TypeError,KeyError,ArithmeticError) as ex:
        print(json.dumps({"status":"rejected","reason":str(ex)},ensure_ascii=False),file=sys.stderr)
        return 2
    print(json.dumps(result,indent=2))
    return 0

if __name__=="__main__":
    sys.exit(main())
