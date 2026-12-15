"""Independent exact review of the five archived layouts. Standard library only.

Directly extract positive square roots in Q(sqrt(u),sqrt(v)). Compare the
chosen gap to the full list, reconstruct centers from linear equations, and
check each ideal disk and printed rational witness against walls and previous
disks. No imports from the generator, its verifier, or its arithmetic helpers.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt
from pathlib import Path
import hashlib
import json
import signal
import xml.etree.ElementTree as XML

ROOT = Path(__file__).resolve().parents[1]
UNIT = 1 << 320
ZERO = (Q(0),)*4
ONE = (Q(1),)+ZERO[1:]
CASES = (
    ('345', 2, 5, 6, {'sides':['3','4','5']}),
    ('12', 3, 2, 12, {'sides':['1','1','1']}),
    ('13', 3, 2, 13, {'sides':['1','1','1']}),
    ('100', 2, 5, 100, {'vertices':['0','0','5','0','3.2','2.4']}),
    ('prefix', 199, 201, 348, {'sides':['1','100','100']}),
)


def check(ok, label):
    if not ok:
        raise ArithmeticError(label)


def rat(x):
    return (Q(x),)+ZERO[1:]


def add(x, y):
    return tuple(a+b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def times(x, n):
    return tuple(n*t for t in x)


def prod(x, y, u, v):
    n = len(x)
    out = [Q(0)]*n
    for i in range(n):
        if not x[i]:
            continue
        for j in range(n):
            if not y[j]:
                continue
            overlap = i & j
            factor = (u if overlap & 1 else 1)*(v if overlap & 2 else 1)
            out[i ^ j] += factor*x[i]*y[j]
    return tuple(out)


def inverse(x, u, v):
    if len(x) == 1:
        return (1/x[0],)
    n = len(x)//2
    conj = x[:n]+times(x[n:], -1)
    norm = prod(x, conj, u, v)
    check(not any(norm[n:]), "field norm")
    w = inverse(norm[:n], u, v)
    return prod(conj, w+ZERO[:n], u, v)


@lru_cache(None)
def bounds(u, v, bits):
    e = 1 << bits
    return tuple((Q(isqrt(a*e*e), e), Q(isqrt(a*e*e)+(a!=1), e))
                 for a in (1,u,v,u*v))


def bracket(x, u, v, bits=335):
    lo = hi = 0
    for a,(l,h) in zip(x,bounds(u,v,bits)):
        if a:
            lo += a*(l if a>0 else h)
            hi += a*(h if a>0 else l)
    return lo, hi


def sign(x,u,v):
    if not any(x):
        return 0
    for bits in (100,300,900,2700):
        lo,hi=bracket(x,u,v,bits)
        if lo>0:
            return 1
        if hi<0:
            return -1
    raise ArithmeticError("unresolved radical sign")


@lru_cache(maxsize=8192)
def root_or_none(x,u,v):
    """Positive root, or None if the root does not lie in this field."""
    if len(x)==1:
        if x[0]<0:
            return None
        candidate=Q(isqrt(x[0].numerator),isqrt(x[0].denominator))
        return (candidate,) if candidate*candidate==x[0] else None
    n = len(x)//2
    f = u if n==1 else v
    a,b=x[:n],x[n:]
    norm = sub(prod(a,a,u,v),times(prod(b,b,u,v),f))
    y=root_or_none(norm,u,v)
    if y is None:
        return None
    for delta in (y,times(y,-1)):
        p=root_or_none(times(add(a,delta),Q(1,2)),u,v)
        if p is None:
            continue
        q=root_or_none(times(sub(a,delta),Q(1,2*f)),u,v)
        if q is None:
            continue
        for candidate in (p+q,p+times(q,-1)):
            if prod(candidate,candidate,u,v)==x:
                return candidate if sign(candidate,u,v)>=0 else times(candidate,-1)
    return None


def pi_interval():
    # pi/4 = arctan(1/2) + arctan(1/3), using addition on (0,pi/2).
    def atan(n):
        high=sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(151))
        return high-Q(1,303*n**303),high
    return tuple(4*(a+b) for a,b in zip(atan(2),atan(3)))


def radial_floor(x,p):
    """A rational lower bound for x**(p/163) by integer bisection."""
    check(0<x<=4, 'radial argument')
    d=1<<190
    limit=(x**p*d**163).__floor__()
    lo,hi=0,4*d+1
    while lo+1<hi:
        mid=(lo+hi)//2
        if mid**163<=limit:
            lo=mid
        else:
            hi=mid
    check(lo**163<=limit<(lo+1)**163, 'radial power')
    return Q(lo,d)


def audit_bounds(records,n,edges,area,pi,ideal,witness,proven):
    a,b,c=edges
    P=a+b+c
    x=P*P/(4*pi[1]*area[1]*n)
    xmax=P*P/(4*pi[0]*area[0]*n)
    wall=1/x
    if xmax<=4:
        wall=min(wall,1-Q(33,250)*radial_floor(x,87)-Q(2,125)*radial_floor(x,125))
    length2=min(P*P,4*pi[1]*area[1]/ideal[0])
    def odd_bound(q):
        # Rearrange the strengthened odd bound, then square away sqrt(n) L*.
        y=(1/q-1-Q(1,2*n))*48*area[1]*n/(pi[0]*(a**3+b**3+c**3))
        return y<=0 or y*y*length2*n<=1
    def power_bound(q):
        return q>=1 or ((1-q)*Q(25,2))**500*n**271<=1
    def upper(q):
        return q>=wall or (proven and q>=ideal[1]) or odd_bound(q) or power_bound(q)
    for rec in records:
        lo,hi=map(Q,rec['optimal_coverage'])
        greedy=tuple(map(Q,rec['ideal_greedy_coverage']))
        check(all(0<Q(rec[k])<=1 for k in ('wall_upper','odd_upper','power_upper')),
              'individual upper bound ranges')
        check(0<lo<=ideal[0]<=ideal[1]<=hi<=1 and upper(hi),'optimal bound')
        check(greedy[0]<=ideal[0] and ideal[1]<=greedy[1],'greedy enclosure')
        check(Q(rec['wall_upper'])>=wall,'wall bound')
        check(odd_bound(Q(rec['odd_upper'])),'odd bound')
        check(power_bound(Q(rec['power_upper'])),'power bound')
        gap=Q(rec['ideal_greedy_gap_upper'])
        check(gap==0 if proven else gap>0 and upper(gap+ideal[0]),'ideal gap')
        if 'rational_witness_gap_upper' in rec:
            gap=Q(rec['rational_witness_gap_upper'])
            check(gap>=0 and upper(gap+witness[0]),'witness gap')


def verify(name,u,v,n,src,base=ROOT):
    check(all(isqrt(a)**2!=a for a in (u,v,u*v)),"basis")
    def mul(x,y):
        return prod(x,y,u,v)
    def div(x,y):
        return mul(x,inverse(y,u,v))
    def sq(x):
        return mul(x,x)
    def root(x):
        r=root_or_none(x,u,v)
        check(r is not None and sq(r)==x and sign(r,u,v)>=0,"square root")
        return r
    def det(x,y):
        return sub(mul(x[0],y[1]),mul(y[0],x[1]))
    def dot(x,y):
        return add(mul(x[0],y[0]),mul(x[1],y[1]))
    def diff(x,y):
        return sub(x[0],y[0]),sub(x[1],y[1])
    def dist2(x,y):
        d=diff(x,y)
        return dot(d,d)
    def inside(lh,x):
        return Q(lh[0])<=x[0]<=x[1]<=Q(lh[1])
    loc=base/'algorithm'/('demo-'+name)
    data=json.loads((loc/'layout.json').read_text())
    cert=json.loads((loc/'certificate.json').read_text())
    raw=json.dumps(data,sort_keys=True,separators=(',',':')).encode()
    check(hashlib.sha256(raw).hexdigest()==cert['layout_sha256_canonical_json'],'digest')
    check(cert['n']==data['n']==n==len(data['disks']),'disk count')
    check(cert['input']==data['input']==src,'input')
    check(data['status']=='greedy_candidate' and data['order']=='exact_radical'
          and data['digits']==40,'mode')
    symbolic=cert['symbolic_layout']['formulas']
    check(len(symbolic)==n,'symbolic expression count')
    xml=XML.parse(loc/'layout.svg')
    check(len(xml.findall('.//{http://www.w3.org/2000/svg}circle'))==n,'svg count')
    if 'sides' in src:
        a,b,c=map(Q,src['sides'])
        vx=(c*c+b*b-a*a)/(2*c)
        V=[(ZERO,ZERO),(rat(c),ZERO),(rat(vx),root(rat(b*b-vx*vx)))]
    else:
        raw=list(map(rat,src['vertices']))
        V=list(zip(raw[::2],raw[1::2]))
    area2=det(diff(V[1],V[0]),diff(V[2],V[0]))
    check(sign(area2,u,v)==1,'these five examples must be counterclockwise')
    sides=[root(dist2(V[i-2],V[i-1])) for i in range(3)]
    check(all(not any(q[1:]) and q[0]>0 for q in sides),'rational edge lengths')
    a,b,c=(t[0] for t in sides)
    s=(a+b+c)/2
    R=times(area2,1/(2*s))
    I=tuple(times(add(add(times(V[0][j],a),times(V[1][j],b)),times(V[2][j],c)),
                  1/(2*s)) for j in range(2))
    corner=[]
    lam=[]
    for i,d in enumerate((a,b,c)):
        t=times(R,1/(s-d))
        lam.append(add(t,root(add(ONE,sq(t)))))
        corner.append(sq(lam[i]))
    # Inward offset constraints n_i . p = h_i + r.
    walls={}
    for i,length in enumerate((a,b,c)):
        dx,dy=diff(V[i-1],V[i-2])
        normal=times(dy,-1/length),times(dx,1/length)
        walls[-1-i]=(normal,dot(normal,V[i-2]))
    inc=ONE
    bends={k:ZERO for k in walls}
    # Store (exact normalized curvature, insertion id, rational enclosure).
    active={(-3,-2,-1):(inc,0,(Q(1),Q(1)))}
    serial=ties=checks=0
    disks=[]
    reported=[]
    boxes=[]
    ratios=[[ONE] for _ in range(3)]
    def check_expression(expr,center,r):
        # Verify the recorded symbolic formula backwards against the contact
        # equations. This never constructs any symbolic reflection coefficients.
        kind=expr['kind']
        if kind=='incircle':
            check(center==I and r==R,'incircle formula')
            return
        i,k=expr['vertex'],expr['k']
        check(0<=i<3 and 0<=k<n,'corner parameters')
        while len(ratios[i])<=k:
            ratios[i].append(div(ratios[i][-1],corner[i]))
        ratio=ratios[i][k]
        rho=mul(R,ratio)
        p=tuple(add(t,mul(ratio,sub(c0,t))) for t,c0 in zip(V[i],I))
        if kind=='corner':
            check(k>=1 and center==p and r==rho,'corner formula')
            return
        side=expr['side']
        check(kind=='branch' and side!=i and 0<=side<3,'branch parameters')
        A,B,C,M,N,H=expr['coefficients']
        end=V[3-i-side]
        e=tuple(div(t,sides[side]) for t in diff(V[i],end))
        normal=walls[-1-side][0]
        D=div(rho,r)
        check(D==add(rat(A),add(times(lam[i],B),times(corner[i],C))),'branch bend')
        delta=diff(center,p)
        check(div(dot(delta,e),r)==add(rat(M),times(lam[i],N)),'branch parallel')
        check(add(div(dot(delta,normal),r),D)==rat(H),'branch normal')
    limits=[Q(8),Q(6),Q(5),Q(4),Q(25,12)]
    counts=[0]*6
    area_sum=[0,0]
    shrink=Q(cert['rational_radius_factor'])
    eps=Q(1,10**(data['digits']-3))
    check(shrink==1-eps and shrink>0,'witness scale')
    check(len(data['vertices'])==3 and all(len(p)==2 for p in data['vertices']),
          'vertex count')
    for p,q in zip(V,data['vertices']):
        for coordinate,printed in zip(p,q):
            tol=eps*bracket(R,u,v)[0]
            lo,hi=bracket(coordinate,u,v)
            check(Q(printed)-tol<=lo<=hi<=Q(printed)+tol,'printed triangle')
    for i,row in enumerate(data['disks']):
        face=tuple(row['contacts'])
        check(row['id']==i and face in active,'active gap')
        key,age,range_key=active.pop(face)
        for other,other_age,interval in active.values():
            checks+=1
            if range_key[1]<interval[0]:
                continue
            if key==other:
                check(age<other_age,'equal priorities must use creation order')
                ties+=1
            else:
                check(sign(sub(other,key),u,v)>0,'strict priority')
        bends[i]=key
        for j,limit in enumerate(limits):
            counts[j]+=int(sign(sub(key,rat(limit)),u,v)<=0)
        x=times(sub(key,ONE),2*s/max(a,b,c))
        counts[5]+=int(sign(sub(sq(x),rat(3)),u,v)<=0)
        r=div(R,key)
        check(sign(r,u,v)>0,'radius')
        # Intersect two linear constraints from the three prescribed contacts.
        lines=[]
        partners=[]
        for j in face:
            if j<0:
                normal,h=walls[j]
                lines.append((*normal,add(h,r)))
            else:
                p,rr=disks[j]
                partners.append((p,sub(dot(p,p),sq(add(rr,r)))))
        for p,k in partners[1:]:
            x,y=diff(p,partners[0][0])
            lines.append((times(x,2),times(y,2),sub(k,partners[0][1])))
        x1,y1,h1=lines[0]
        x2,y2,h2=lines[1]
        den=det((x1,y1),(x2,y2))
        center=(div(det((h1,y1),(h2,y2)),den),div(det((x1,h1),(x2,h2)),den))
        for j in face:
            if j<0:
                normal,h=walls[j]
                check(dot(center,normal)==add(h,r),'exact wall tangency')
            else:
                p,rr=disks[j]
                check(dist2(center,p)==sq(add(rr,r)),'exact disk tangency')
        check_expression(symbolic[i],center,r)
        for normal,h in walls.values():
            check(sign(sub(dot(normal,center),add(h,r)),u,v)>=0,'ideal wall')
        qx,qy,qr=(Q(row[t]) for t in ('x','y','r'))
        box=[]
        for coordinate,target in zip((*center,r),(qx,qy,qr)):
            lo,hi=bracket(coordinate,u,v)
            check(target-eps*qr<=lo<=hi<=target+eps*qr,'printed coordinates')
            box.extend(((lo*UNIT).__floor__(),(hi*UNIT).__ceil__()))
        x0,x1,y0,y1,r0,r1=box
        check(r0>0,'radius lower endpoint')
        for j,(s0,s1,t0,t1,w0,w1) in enumerate(boxes):
            dx=max(0,x0-s1,s0-x1)
            dy=max(0,y0-t1,t0-y1)
            if dx*dx+dy*dy<(r1+w1)**2:
                p,rr=disks[j]
                check(sign(sub(dist2(center,p),sq(add(rr,r))),u,v)>=0,'ideal disks')
        boxes.append(box)
        disks.append((center,r))
        lo,hi=bracket(r,u,v)
        check(lo>0,'positive radius bracket')
        area_sum[0]+=(lo*lo*UNIT).__floor__()
        area_sum[1]+=(hi*hi*UNIT).__ceil__()
        wr=qr*shrink
        for normal,h in walls.values():
            margin=sub(dot(normal,(rat(qx),rat(qy))),add(h,rat(wr)))
            check(sign(margin,u,v)>=0,'rational witness wall')
        for x,y,t in reported:
            check((qx-x)**2+(qy-y)**2>=(wr+t)**2,'rational witness disks')
        reported.append((qx,qy,wr))
        for removed in range(3):
            child=face[:removed]+face[removed+1:]+(i,)
            if child[1]<0:
                vertex=next(j for j in range(3) if -1-j not in child)
                B=mul(key,corner[vertex])
            else:
                x,y,z=(bends[j] for j in child)
                radical=root(add(add(mul(x,y),mul(x,z)),mul(y,z)))
                B=add(add(add(x,y),z),times(radical,2))
            serial+=1
            check(child not in active,'duplicate active gap')
            active[child]=(B,serial,bracket(B,u,v,120))
    check(len(active)==2*n+1 and checks==n*(n-1),'gap counts')
    if name=='prefix':
        check(all(sign(sub(B,rat(8)),u,v)>0 for B,_,_ in active.values()),'349th rank')
    pre=data['prefix_certificate']
    levels=[pre]+[pre[k] for k in ('sixth','fifth','quarter','chain','width')]
    for level,count in zip(levels,counts):
        check(level['through_n']==count and level['criterion_holds'] is (count==n),
              'prefix criteria')
    proof=data['optimality_proof']
    through=max(counts[0],min(n,13))
    proven=through==n
    check(through==proof['through_n'] and proof['covers_requested_n'] is proven,'scope')
    check(proof==cert['optimality_proof'] and pre==cert['prefix_certificate'],'proof data')
    check(cert['ideal_greedy_optimal_within_proved_scope'] is proven,'ideal scope')
    check(cert['ideal_greedy_optimal_by_prefix_theorem'] is (counts[0]==n),'prefix status')
    check(cert['rational_witness_claimed_optimal'] is False,'witness scope')
    S=Q(area_sum[0],UNIT),Q(area_sum[1],UNIT)
    area=bracket(times(area2,Q(1,2)),u,v)
    pi=pi_interval()
    A=S[0]*pi[0],S[1]*pi[1]
    W=sum(w*w for x,y,w in reported)
    WA=W*pi[0],W*pi[1]
    ideal=A[0]/area[1],A[1]/area[0]
    witness=WA[0]/area[1],WA[1]/area[0]
    check(inside(cert['greedy_sum_r2'],S),'greedy sum')
    check(inside(cert['greedy_area'],A),'greedy area')
    check(inside(cert['greedy_coverage'],ideal),'greedy coverage')
    check(inside(cert['witness_area'],WA),'witness area')
    check(inside(cert['coverage_bounds']['rational_witness_coverage'],witness),
          'witness coverage')
    for key,(l,h) in [('triangle_area',area),('sum_r2',S),('total_area',A),('coverage',ideal)]:
        value=Q(data[key])
        check(value*(1-eps)<=l<=h<=value*(1+eps),'printed '+key)
    audit_bounds((data['coverage_bounds'],cert['coverage_bounds']),
                 n,(a,b,c),area,pi,ideal,witness,proven)
    print('PASS',name,'n',n,'gap_comparisons',checks,'equal_pairs',ties,
          'ideal_pairs',n*(n-1)//2,'witness_pairs',n*(n-1)//2,
          'proved_through',through,'scope',*counts,flush=True)


if __name__=='__main__':
    if hasattr(signal,'alarm'):
        signal.alarm(100)
    for case in CASES:
        verify(*case)
