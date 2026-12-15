"""Construct initial guesses only. verify18.py checks them independently of this calculation."""
from bip_search import *
from fractions import Fraction
import json

def hints(shape,f):
    rs=S.evaluate(f,shape,())[0]
    radii=tuple(1/z for z in shape)+rs
    L=np.zeros((len(radii),len(radii)))
    for i,j,k in f:
        a,b,c=[radii[t] for t in (i,j,k)]
        h=math.sqrt(a*b*c/(a+b+c))
        for u,v in itertools.combinations((i,j,k),2):
            w=h/(radii[u]+radii[v])
            L[u,u]+=w
            L[v,v]+=w
            L[u,v]-=w
            L[v,u]-=w
    widths=np.linalg.solve(L[3:,3:],np.ones(len(rs)))
    return [round(1e14/a) for a in rs],[round(1e4*w) for w in widths]

if __name__=='__main__':
    S.setup()
    cases=[]
    for shape in ((.2,.7,1.),(.5,.75,1.)):
        f=bip(10)
        val,(i,ring,vs)=sample(f,shape)
        frames=[f]+list(erase(f,13,i,ring))
        print(shape,i,ring,vs)
        cases.append(dict(shape=[str(Fraction(a).limit_denominator(100)) for a in shape],faces=f,x=i,ring=ring,hints=[hints(shape,g) for g in frames]))
    Path('hints18.json').write_text(json.dumps(cases,indent=1)+'\n')

