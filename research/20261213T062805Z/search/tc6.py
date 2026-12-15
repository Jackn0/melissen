"""Triangle root with a finite irreducible core and unbounded greedy descendants.
Integer positive-part test from the two angular progressions. All thresholds >=1/6 through 1/5.
"""
from pathlib import Path
import ctypes as C
import sys,math,time
from functools import lru_cache
from collections import Counter
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'atlas'))
from root import setup,Problem,tA,exterior,cores,vv,T,V
Q=vv.Q
D=V*V
def ceil(a,b):return -(-a//b)
def certify(f,m,stats):
    p=Problem(f,m)
    guess=lru_cache(4000)(p.approx)
    wall=[pair for row in p.links for pair in row]
    def box(b,B,c,C):
        low=(tA(B,C),b,c);high=(tA(b,c,True),B,C)
        Y=guess(B,C,1)
        if Y is None:return
        if min(Y)**2*6<=Q*Q:return 'small'
        X=guess(b,c,-1)
        if X is None or any(x>y for x,y in zip(X,Y)) or low[0]<=0:return
        lo=[sum(X[i]*X[j] for i,j in links) for links in p.links]
        hi=[sum(Y[i]*Y[j] for i,j in links) for links in p.links]
        ud=[max(0,lo[v-1]+lo[v-2]-hi[v]) for v in range(3)]
        R=max(max(X)**2,*(X[p.corner[v]]**2+(V-z*z)*ud[v]//(2*T*z) for v,z in enumerate(high) if z))
        z=low[0]
        RR=Q*Q+ceil((V-z*z)*(hi[1]+hi[2]-lo[0]),2*T*z)
        if R>RR or min(Y)**2*6<=R:return 'size'
        r=[min(V,ceil(y*y*V,R)) for y in Y]
        bottom=D//36
        top=min(ceil(D,25),min(r)**2)
        if top<=bottom:return 'cut'
        base=D-sum(u*u for u in r)
        # wall radii squared upper, using witness Y in the anchored scale
        roots=[]
        for i,j in wall:
           h=ceil(V*(Y[i]*Y[j])**2,R*(Y[i]+Y[j])**2)
           if h*h>bottom:roots.append(h*h)
        corners=[]
        for k in range(3):
           x=low[k];z=high[k];g=x*x;G=z*z
           # first angular chain radius and first single-wall side radius
           if g*g<=bottom:continue
           i=p.corner[k]
           a=r[i]*r[i]
           u=ud[k]*V//RR
           b0=X[i]*X[i]*V//RR
           weight=max(V*(D-a)//(D-g*g),u*(V+b0)*T//(2*z*(V+G)))
           powers=[]
           H=V*g//((T+x)*(T+x))
           P=V
           for _ in range(m):
               if weight<=0:break
               powers.append(min(V,weight*V//P))
               weight-=P
               P=ceil(P*G*G,D)
           corners.append((a,g,H,powers))
        def check(extra):
            entries=[(x,-V) for x in roots]
            for a,g,H,powers in corners:
                for q,w in [(g,1),(H,2)]:
                   if q*q<=bottom:continue
                   for j in range(extra):
                      t=q*q
                      entries.append((t,w*V))
                      z=ceil(t*a,D)
                      if z>bottom:entries.append((z,-w*V))
                      q=q*g//V
                      if q*q<=bottom:break
                   for frac in powers:
                      if q*q<=bottom:break
                      entries.append((q*q,w*frac));q=q*g//V
            stats['events']+=len(entries)
            entries.extend([(top,0),(bottom,0)])
            constant=V*base;slope=V*(m-1)
            for x,w in sorted(entries,reverse=True):
               if x<=top and constant+slope*x<=0:return False
               constant+=w*x;slope-=w
            return True
        if check(0):return 'gap0'
        if check(2):return 'gap2'
        if check(8):return 'gap8'
    def visit(b,B,c,C,depth=0):
       if exterior(b,B,c,C):stats['outside']+=1;return
       a=box(b,B,c,C)
       if a:
          stats[a]+=1
          stats['depth']=max(depth,stats['depth']);return
       if depth>=42:raise ValueError((b,B,c,C,f))
       stats['splits']+=1
       if B-b>=C-c:
          x=(b+B)//2
          visit(b,x,c,C,depth+1);visit(x,B,c,C,depth+1)
       else:
          y=(c+C)//2
          visit(b,B,c,y,depth+1);visit(b,B,y,C,depth+1)
    visit(2*T//5,T,0,T)
    guess.cache_clear()
    stats['maps']+=1
if __name__=='__main__':
    setup(str(Path(__file__).resolve().parent/'tguess.so'))
    for m in map(int,sys.argv[1:]):
       start=time.monotonic()
       count=Counter()
       for i,f in enumerate(cores.read(m)):
          certify(f,m,count)
          if (i+1)%100==0:print('partial',m,i+1,dict(count),time.monotonic()-start,flush=True)
       assert count['splits']+count['maps']==sum(count[k] for k in ('outside','small','size','cut','gap0','gap2','gap8'))
       print('PASS',m,dict(count),time.monotonic()-start,flush=True)
