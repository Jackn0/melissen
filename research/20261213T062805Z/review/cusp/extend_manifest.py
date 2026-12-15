"""Cross-check input digests, subdivisions and all parameter intervals."""
from pathlib import Path
from hashlib import sha256
import re
root=Path(__file__).resolve().parents[2]
w=root/'review'/'cusp'/'extended'
def check(e):
 if not e:raise RuntimeError("ledger mismatch")
expected={}
last=2000000000000
manifest=(w/'manifest.txt').read_text().splitlines()
batch=[line[6:] for line in (w.parent/'extend.log').read_text().splitlines() if line.startswith('built ')]
check(manifest==batch)
for n,row in enumerate(manifest):
 i,l,r,c=row.split()
 l,r,c=map(int,(l,r,c))
 check(i==f'{n:03d}' and l==last and l<r and (c==0 or (c>=2000000000000 and c<=2200000000000 and (c<l or c>r))))
 h=(w/(i+'.hdr')).read_bytes()
 a,b,x,y=map(int,h.split());check((a,b)==(l,r) and 0<=x<=y)
 t=(w/(i+'.dat')).read_bytes()
 check(len(t.splitlines())==512)
 for line in t.splitlines():
    v=list(map(int,line.split()))
    check(len(v)==12 and v[1]<=10**12 and all(0<=u<=v0 for u,v0 in zip(v[::2],v[1::2])))
 expected[i]=[l,r,sha256(h+t).hexdigest()]
 last=r
check(last==2200000000000 and len(expected)==100)
print('generated segments',len(expected),'upper endpoint',last)
for family,files in [('ab',['review/cusp/extend.log']),('ac_bc_cc',['search/hs_extended.log'])]:
 seen=set()
 totals=[0]*5
 for f in files:
    for row in (root/f).read_text().splitlines():
        if row.startswith(('summary ','built ')):continue
        if family=='ab':
            m=re.fullmatch(r'PASS (\d{3}) (\d+) (\d+) ([a-f0-9]{64}) .+ FAR passed boxes (\d+) PASS ab boxes (\d+) skipped (\d+) proved (\d+) depth (\d+) trigonometric nodes (\d+)',row)
            check(m)
            i,l,r,key,F,T,S,P,D,K=m.groups()
        else:
            i,l,r,T,S,P,K,D,key=row.split();F='0'
        check(i in expected and i not in seen and expected[i]==[int(l),int(r),key])
        seen.add(i)
        F,T,S,P,D,K=map(int,(F,T,S,P,D,K))
        check(T==2*(S+P)-1 and P>0 and D>0 and K>0)
        totals=[totals[0]+F,totals[1]+T,totals[2]+P,max(totals[3],D),totals[4]+K]
 check(seen==set(expected))
 print(family,'segments',len(seen),'far,total,proved,max_depth,trig',*totals)
