"""Exploration only. No floating-point claim is a proof."""
from pathlib import Path
import itertools, math, sys, random, collections
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'20261213T062805Z/review/reembed'))
import search as S

def alt(f,i):
 d=S.orientation(f)
 start=next(u for u,v in d if v==i)
 ring=[start]
 while d[i,ring[-1]]!=start:ring.append(d[i,ring[-1]])
 m=len(ring)
 if m!=4:return
 rest=[t for t in f if i not in t]
 for j in range(2):
    r=ring[j:]+ring[:j]
    g=tuple(tuple(k-(k>i) for k in e) for e in rest+[(r[0],r[p],r[p+1]) for p in range(1,len(r)-1)])
    yield set(ring),g

def study(n,shape,cap=500):
 cnt=collections.Counter()
 worst={}
 for idx,f in enumerate(itertools.islice(S.roots(n),cap)):
    rs=S.evaluate(f,shape,())[0]
    x=rs.index(min(rs))
    q=list(alt(f,x+3))
    if not q:continue
    adj=q[0][0]
    w=rs[x]
    a,b=[S.evaluate(g,shape,())[0] for z,g in q]
    old=rs[:x]+rs[x+1:]
    A=[(r*r-t*t)/w**2 for r,t in zip(a,old)]
    B=[(r*r-t*t)/w**2 for r,t in zip(b,old)]
    neigh=[(k+3+(k>=x)) in adj for k in range(n-1)]
    for tag,sel in (('all',list(range(n-1))),('rim',[k for k,z in enumerate(neigh) if z]),('far',[k for k,z in enumerate(neigh) if not z])):
       lo=0.;hi=1.
       for k in sel:
          if A[k]<-1e-8 and B[k]<-1e-8:lo=5
          elif A[k]<-1e-8:hi=min(hi,B[k]/(B[k]-A[k]))
          elif B[k]<-1e-8:lo=max(lo,B[k]/(B[k]-A[k]))
       cnt[tag+'-fail']+=lo>hi+1.e-6
       neg=sum(min((A[k]+B[k])/2,0) for k in sel)
       av=sum((A[k]+B[k])/2 for k in sel)
       for key,v in ((tag+'-neg',neg),(tag+'-ave',av),(tag+'-bound',hi-lo)):
          if key not in worst or worst[key][0]>v:worst[key]=v,idx
    cnt['seen']+=1
 return dict(cnt),{k:(round(v,6),i) for k,(v,i) in worst.items()}

if __name__=='__main__':
 S.setup()
 for s in [(1,1,1),(0,.02,1),tuple([-math.pi/3]*3),(-.2,0,1)]:
    for n in range(3,12):
       print(s,n,*study(n,s),flush=True)
    S.evaluate.cache_clear()

