"""Create integer enclosures for the four bend coefficients in primitive triangular maps."""
import gzip,json,sys
from pathlib import Path
from math import isqrt
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'review'))
from ten import angles,require,canonical_graph,expect
U=1<<30
Q=1<<36

def coeff(m):
    folder=ROOT/'four'
    keys=set()
    with gzip.open(folder/f"core{m}.jsonl.gz",'rt') as source,gzip.open(folder/f"axis{m}.gz",'rt') as trace:
        for index,line in enumerate(source):
            f=json.loads(line)
            require(f[0]==[0,1,3],"first face")
            key=canonical_graph(tuple(map(tuple,f)),m)
            require(key not in keys,"duplicate")
            keys.add(key)
            rows=[]
            for i in range(3):
                vals=list(map(int,next(trace).split()))
                require(len(vals)==2*m and min(vals)>0,"size")
                x,y=vals[:m],vals[m:]
                require(all(u<=v for u,v in zip(x,y)),"reversed axis")
                angles(f,m,i,x,True);angles(f,m,i,y,False)
                rows.append([(Q*Q*U//(a*a),-(-Q*Q*U//(b*b))) for b,a in zip(x,y)])
            rows=list(zip(*rows))
            out=[]
            for col in rows:
                (a,A),(b,B),(c,C)=col
                low=isqrt(max(0,U*U+2*(a*b+a*c+b*c)-A*A-B*B-C*C))
                up=isqrt(U*U+2*(A*B+A*C+B*C)-a*a-b*b-c*c)+1
                out.append(col+((low,up),))
            yield f,out
        require(trace.read()=="","trace mismatch")
        require(len(keys)==expect(m)[1][m],"bad graph count")

def record(m):
    for i,(f,out) in enumerate(coeff(m)):
        print(m,i)
        print(*(x for item in f for x in item))
        for col in out:print(*(v for q in col for v in q))

if __name__=='__main__':
    for n in map(int,sys.argv[1:]):record(n)
