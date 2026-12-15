"""Independent angle, inversion, and positive-part checks for L, all t>=min r."""
from math import isqrt
from collections import Counter
from pathlib import Path
from functools import lru_cache
from itertools import combinations,permutations
from fractions import Fraction as F
import sys,json,gzip
Q=2**36
B=2**78
D=2**44
R=2**80
FOUR=Path(__file__).resolve().parents[1]/'four'
def ceil(n,d):return -(-n//d)

def arc(x,up):
    # atan(x/B), x/B <= .5, alternating enclosure 40+up terms.
    assert 0<=x<=B//2
    lo=hi=x;s=0
    for i in range(40+up):
       d=2*i+1
       z=-lo if i%2 and up else -hi if i%2 else hi if up else lo
       s+=ceil(z,d) if up else z//d
       hi=ceil(hi*x*x,B*B);lo=(lo*x*x)//(B*B)
    return s
def theta(n,d,up):
    # tan^2(alpha)=n/d, d=0 is allowed. Apply half-angle twice.
    p=isqrt((n+d)*B*B);q=isqrt(d*B*B);r=isqrt(n*B*B)
    if up:
       t=ceil((r+1)*B,p+q)
       z=ceil(t*B,B+isqrt(B*B+t*t))
    else:
       t=(r*B)//(p+q+2)
       z=(t*B)//(B+isqrt(B*B+t*t)+1)
    return 4*arc(z,up)
pi_l=16*arc(B//5,False)-4*arc(ceil(B,239),True)
pi_h=16*arc(ceil(B,5),True)-4*arc(B//239,False)
assert pi_h>pi_l>3*B

def check_axis(m,f,axis,values,lower):
    # Detect the signs using scalar angle enclosures, no complex products.
    x=[0,0,0]+list(values);x[axis]=Q
    sums=[0]*(m+3)
    for face in f:
       for i in face:
          if i<3:continue
          a=x[i]**2;b,c=(x[j]**2 for j in face if j!=i)
          if b*c:n,d=b*c,a*(a+b+c)
          elif b+c:n,d=b+c,a
          else:n,d=1,0
          sums[i]+=theta(n,d,not lower)
    if lower:assert min(sums[3:])>pi_h
    else:assert max(sums[3:])<pi_l

def key(m,f):
    # Exhaustive canonicalization only needed through m=6.
    faces={tuple(sorted(x)) for x in f+[(0,1,2)]}
    assert (0,1,3) in faces and len(faces)==2*m+2
    ng=[set() for _ in range(m+3)]
    for face in faces:
       for u,v in combinations(face,2):ng[u].add(v);ng[v].add(u)
    for i in range(m+3):
       assert len(ng[i])>=4
       j=min(ng[i]);queue=[j]
       for j in queue:
          nxt=ng[j]&ng[i]
          assert len(nxt)==2 and all(tuple(sorted([i,j,v])) in faces for v in nxt)
          queue.extend(nxt-set(queue))
       assert set(queue)==ng[i]
    return min(tuple(sorted(tuple(sorted([p[i],p[j],p[k]])) for i,j,k in faces))
               for tail in permutations(range(4,m+3))
               for p in [(0,1,2,3)+tail])

def read(m):
    keys=set()
    with gzip.open(FOUR/f'core{m}.jsonl.gz','rt') as src,gzip.open(FOUR/f'axis{m}.gz','rt') as tr:
       for line in src:
          f=json.loads(line);g=key(m,f);assert g not in keys;keys.add(g)
          rows=[]
          for j in range(3):
             z=list(map(int,next(tr).split()))
             assert len(z)==2*m and min(z)>0
             check_axis(m,f,j,z[:m],True);check_axis(m,f,j,z[m:],False)
             rows.append([(Q*Q*D//(b*b),ceil(Q*Q*D,a*a)) for a,b in zip(z[:m],z[m:])])
          out=[]
          for idx,col in enumerate(zip(*rows)):
             us=[];vs=[]
             for i in range(3):
                (x,X),(y,Y),(z,Z)=col[i],col[i-1],col[i-2]
                w=max(abs(x-Y-Z),abs(X-y-z));v=max(0,x-Y-Z,y+z-X)
                us.append(isqrt(max(0,D*D+4*y*z-w*w)))
                vs.append(isqrt(D*D+4*Y*Z-v*v)+1)
             assert max(us)<=min(vs)
             out.append(col+((max(us),min(vs)),))
          assert f[0]==[0,1,3]
          assert all(any(i>=4 for i in z) for z in f[1:])
          a,b,c,e=out[0]
          assert c[0]<=D<=c[1]
          p=isqrt(max(a[0],b[0])*D)
          assert p>=D and p*p<=min(a[1],b[1])*D
          yield f[1:],out,p
       assert not tr.read()
    assert len(keys)=={3:1,4:3,5:12,6:52}[m]

def radial(col,x,y,up):
    div=ceil if up else int.__floordiv__
    a=div(x*x*y,D*D);b=div(x*x,D);s=isqrt(a*b+D*(a+b))+up
    k=[a,b,D]
    for ((A0,A1),(B0,B1),(C0,C1),(E0,E1)) in col:
       r=(a*A1+b*B1+s*E1) if up else (a*A0+b*B0+s*E0)
       k.append((C1 if up else C0)+div(r,D))
    return k,s

def run(m):
   total=Counter()
   for idx,(f,col,p) in enumerate(read(m)):
      n,l=divmod(p,D)
      stats=Counter()
      def test(x,X,y,Y,e):
          k,s=radial(col,x,y,False)
          K,S=radial(col,X,Y,True)
          bottom=R*D*D//max(K[3:])**2
          top=ceil(R*D*D,min(k[4:])**2)
          events=Counter()
          def disk(d,wt):
             r2=(R*D*D//(d*d)) if wt>0 else ceil(R*D*D,d*d)
             if r2<=bottom:return False
             events[r2]+=wt
             return True
          def tree(a,b,c,w):
             z=a+b+c+2*(isqrt(a*b+b*c+c*a)+(w>0))
             if disk(z,w):
                tree(a,b,z,w);tree(a,c,z,w);tree(b,c,z,w)
          def step(j,w):
             a,b=k[:2] if w<0 else K[:2]
             u=s if w<0 else S
             div=ceil if w>0 else int.__floordiv__
             def bend(t):return D+div((a+b)*t*t+2*t*u*D,D*D)
             v=bend(j)
             if disk(v,w):
                z=bend(j-D)
                tree(a,z,v,w);tree(b,z,v,w)
          for a,b,c in f:tree(k[a],k[b],k[c],-D)
          for d in k[3:]:disk(d,-D)
          for j in range(1,n+e+1):step(j*D,D)
          if l:step((n+e+1)*D,l)
          for j in range(1,e+1):step(p+j*D,-D)
          stats['knots']+=len(events)
          # Walk upward from the lower cutoff in tau=t^2, accumulating slope.
          value=sum((r-bottom)*w for r,w in events.items())
          if value<=0:return False
          slope=-sum(events.values());a=bottom
          for r in sorted(events):
             if r>=top:break
             value+=(r-a)*slope
             if value<=0:return False
             slope+=events[r];a=r
          return value+(top-a)*slope>0
      def visit(x,X,y,Y,depth):
          if test(x,X,y,Y,0) or (depth>=8 and test(x,X,y,Y,2)) or (depth>=16 and test(x,X,y,Y,7)):
             stats['leaves']+=1;return
          stats['splits']+=1;assert depth<40
          if 3*(X-x)*D>=2*X*(Y-y):
             w=(x+X)//2;visit(x,w,y,Y,depth+1);visit(w,X,y,Y,depth+1)
          else:
             w=(y+Y)//2;visit(x,X,y,w,depth+1);visit(x,X,w,Y,depth+1)
      visit(0,D,0,D,0)
      assert stats['splits']+1==stats['leaves']
      print('checked',m,idx,dict(stats),flush=True)
      total.update(stats)
   print('PASS',m,idx+1,dict(total),flush=True)

if __name__=='__main__':
   for m in map(int,sys.argv[1:]):run(m)
