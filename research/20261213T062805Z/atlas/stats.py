"""Check that the per-graph run logs cover all expected indices and sum the leaf counts.
This is a log sanity check only. Use expand.py or replay.py to verify bounds.
"""
from collections import Counter
from ast import literal_eval
from pathlib import Path
expected=[0,0,0,1,6,30,149,760,3993]
for n in range(3,9):
    R=Counter()
    stats=Counter()
    maxdepth=0
    for line in Path(__file__).with_name(str(n)+'.log').read_text().splitlines():
        s,m,i,t=line.split(maxsplit=3)
        if int(s)!=n or int(i)!=R[int(m)]:raise ValueError('graph index')
        R[int(m)]+=1
        z=literal_eval(t)
        if z.get('split',0)+1!=sum(v for k,v in z.items() if k not in ('split','depth')):raise ValueError('tree')
        maxdepth=max(maxdepth,z.pop('depth',0))
        stats.update(z)
    if R!={m:expected[m] for m in range(3,n+1)}:raise ValueError('incomplete list')
    print(n, 'graphs',sum(R.values()), 'leaves',stats['split']+sum(R.values()),'depth',maxdepth,dict(stats))

