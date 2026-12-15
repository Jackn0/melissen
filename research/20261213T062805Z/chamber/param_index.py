"""Verify continuity, row counts, both sets of input digests and aggregate the logs."""
from pathlib import Path
from hashlib import sha256
here=Path(__file__).resolve().parent
weights=here.parent/'review'/'cusp'/'weights'
def require(b):
    if not b: raise ValueError("mismatch in parameter proof")
ac={}
for line in (here.parent/'review'/'hs_audit.log').read_text().splitlines():
    t=line.split()
    if not t[0].isnumeric():continue
    require(t[0] not in ac and t[4]=='boxes' and t[8]=='proved')
    ac[t[0]]=t[:4]
ab={}
far=allnodes=skipped=passed=depth=trig=0
for line in (here/'param_batch.log').read_text().splitlines():
    a=line.split()
    require(len(a)==35 and a[0]=='PASS' and a[1] not in ab)
    require(a[18:21]==['FAR','passed','boxes'] and a[22:25]==['PASS','ab','boxes'])
    require(a[26::2][:3]==['skipped','proved','depth'] and a[32:34]==['trigonometric','nodes'])
    m,n,k,l,j,v=map(int,[a[i] for i in (21,25,27,29,31,34)])
    require(m>0 and n==2*(k+l)-1 and k>=0 and l>0 and j<=30 and v>=l)
    far+=m;allnodes+=n;skipped+=k;passed+=l;depth=max(depth,j);trig+=v
    ab[a[1]]=a[1:5]
last=1305686728000
manifest=(weights/'manifest.txt').read_text().splitlines()
for i,line in enumerate(manifest):
    name,start,end,other=line.split()
    require(name==f'{i:03d}' and last==int(start)<int(end))
    head=(weights/(name+'.hdr')).read_bytes()
    data=(weights/(name+'.dat')).read_bytes()
    require(head.decode().split()[:2]==[start,end] and len(data.splitlines())==512)
    require(ab[name]==ac[name]==[name,start,end,sha256(head+data).hexdigest()])
    last=int(end)
require(last==2*10**12 and len(ab)==len(ac)==len(manifest))
print('PASS',len(ab),'continuous closed intervals, same SHA256 for both derivative verifiers')
print('FAR',far,'near',allnodes,'skipped',skipped,'passed',passed,'max depth',depth,'trigonometric nodes',trig)
