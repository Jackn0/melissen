"""Independent rational spline checks, then alternate-precision interval replay."""
from fractions import Fraction as Q
from pathlib import Path
from tempfile import TemporaryDirectory
from math import comb
import hashlib,sys,subprocess
base=Path(__file__).resolve().parents[1]
S=base/'search'
table=S/'cd_30.dat'
def check(b):
    if not b:raise AssertionError("unproved")
def add(f,g):
    out=[Q(0)]*max(len(f),len(g))
    for a in f,g:
        for j,x in enumerate(a):out[j]+=x
    return out
def multiply(f,g):
    out=[Q(0)]*(len(f)+len(g)-1)
    for i,x in enumerate(f):
        for j,y in enumerate(g):
            out[i+j]+=x*y
    return out
def scaled(f,x):
    return [a*x for a in f]
def derivative(f):
    return [i*x for i,x in enumerate(f) if i]
def evaluate(f,x):
    return sum(c*x**i for i,c in enumerate(f))
def positive(f,l,r,depth=0):
    # Evaluate power basis in global z directly, enclose on each subinterval.
    lo=sum(c*(l if c>0 else r)**i for i,c in enumerate(f))
    if lo>=0:return 1
    # Bernstein hull, using derivatives at left endpoint.
    d=len(f)-1
    deriv=[]
    for j in range(d+1):
        deriv.append(evaluate(f,l)*(r-l)**j)
        f=scaled(derivative(f),Q(1,j+1))
    vals=[sum(deriv[h]*Q(comb(k,h),comb(d,h)) for h in range(k+1)) for k in range(d+1)]
    if min(vals)>=0:return 1
    def casteljau(vals,depth):
        if min(vals)>=0:return 1
        check(depth<30 and max(vals)>0)
        L=[];R=[]
        while vals:
            L.append(vals[0]);R.append(vals[-1])
            vals=[(x+y)/2 for x,y in zip(vals,vals[1:])]
        return casteljau(L,depth+1)+casteljau(R[::-1],depth+1)
    return casteljau(vals,depth)
def root(x):
    den=10**25;num=0
    # 2/d-2=14/23.
    a=x.numerator**14*den**23
    b=x.denominator**14
    for j in range(den.bit_length(),-1,-1):
        if (num+(1<<j))**23*b<=a:num+=1<<j
    return Q(num,den),Q(num+1,den)
def univariate():
    h,d,w,o,g=([Q(int(v),10**9) for v in row.split()] for row in table.read_text().splitlines())
    n=48
    check(all(len(x)==n+1 for x in (h,d,w,o,g)))
    check(min(o)>=0 and min(g)>=0 and h[0]>0 and h[-1]>-1)
    integral=Q(0);leaves=0
    roots=[root(Q(i,n)) for i in range(n+1)]
    for i in range(n):
        l=Q(i,n);r=Q(i+1,n)
        t=[Q(-i),Q(n)];u=[Q(1+i),Q(-n)]
        # Cubic Hermite as h0(1+2t)u^2+h1(1+2u)t^2+d0tu^2-d1ut^2.
        f=add(multiply(add([h[i]],scaled(t,2*h[i]+d[i])),multiply(u,u)),
              multiply(add([h[i+1]],scaled(u,2*h[i+1]-d[i+1])),multiply(t,t)))
        W=add(scaled(u,w[i]),scaled(t,w[i+1]))
        check(evaluate(f,l)==h[i] and evaluate(f,r)==h[i+1])
        check(evaluate(derivative(f),l)==n*d[i] and evaluate(derivative(f),r)==n*d[i+1])
        for p in (W,[W[0]],add([2],[0,0,0]+scaled(derivative(f),-1)),add([1],[0,0]+f)):
            leaves+=positive(p,l,r)
        if i<20:leaves+=positive(f,l,r)
        for j,c in enumerate(f):
            p=Q(14,23)+j
            co=c/p
            integral+=min(co*(r**j*a-l**j*b) for a in roots[i+1] for b in roots[i])
    integral*=Q(60,23)
    check(integral*8>15)
    print('fractions leaves',leaves,'floor(1e14*I)=',int(integral*10**14),
          'floor(1e14*bI)=',int(integral*Q(8,15)*10**14),flush=True)
def run(*cmd):
    subprocess.run(cmd,check=True,timeout=550)
if __name__=='__main__':
    for p in (table,S/'cd_rings.cpp',S/'cd_verify.py',base/'edge/dyadic.hpp',S/'cd_verify.cpp',S/'dc_table.hpp'):
        print(hashlib.sha256(p.read_bytes()).hexdigest(),p.name,flush=True)
    univariate()
    run(sys.executable,'-B',S/'cd_verify.py',table)
    with TemporaryDirectory() as td:
        tmp=Path(td)
        header=(base/'edge/dyadic.hpp').read_text().replace('int B=36;','int B=42;')
        src=(S/'cd_verify.cpp').read_text().replace('../edge/dyadic.hpp','local.hpp')
        src=src.replace('.002+double','.003+double').replace('Z m=(t.a+t.b)/2;','Z m=(31*t.a+33*t.b)/64;')
        (tmp/'local.hpp').write_text(header)
        (tmp/'proof.cpp').write_text(src)
        (tmp/'dc_table.hpp').write_text((S/'dc_table.hpp').read_text().replace('KLOG=12','KLOG=13'))
        print('bits=42, split 33/64, table 8192, UBSan',flush=True)
        run('clang++','-std=c++17','-O3','-Wall','-Wextra','-ftrapv','-fsanitize=undefined,implicit-integer-truncation',
            '-fno-sanitize-recover=all',tmp/'proof.cpp','-o',tmp/'proof')
        ring=(S/'cd_rings.cpp').read_text().replace('../edge/dyadic.hpp','local.hpp')
        ring=ring.replace('m=(u[k].a+u[k].b)/2;', 'm=(31*u[k].a+33*u[k].b)/64;')
        (tmp/'ring.cpp').write_text(ring)
        run('clang++','-std=c++17','-O3','-Wall','-Wextra','-ftrapv','-fsanitize=undefined,implicit-integer-truncation',
            '-fno-sanitize-recover=all',tmp/'ring.cpp','-o',tmp/'ring')
        run(tmp/'ring')
        run(tmp/'proof','48',table)
