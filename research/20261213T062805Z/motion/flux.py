from pathlib import Path
from arc import *
s=Path(__file__).with_name('arc.py').read_text().split('if __name__')[0]
s=s.replace('def score(t,pr=False):','def score(t,pr=False):').replace('abs(y*z)','np.maximum(0,sg*y*z)').replace('F=(b/d*f).sum()', 'L=np.sqrt(b*f);F=((b/d*f).sum() - (L@sg)**2/d.sum())')
exec(s)
for i in range(3):
 for j in (1,-1):
  sg=j*np.where(np.arange(3)==i,-1,1)
  res=differential_evolution(score,[(0,1)]*2+[(-1,1)]*4,tol=1e-7,seed=i)
  print(sg, res.fun,res.x,flush=True)
  score(res.x,True)
