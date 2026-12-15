"""W_12 root comparison under the two vacant T corners. Exact integer bounds."""
import stream, angle, sector, sys,ctypes as C
from collections import Counter
from functools import lru_cache
from time import monotonic
from sector import Q,T
def proof(f,tally):
    s=sector.Solver(12,f)
    @lru_cache(maxsize=None)
    def pt(y,upper):
        b=s.make(y,upper)
        s.check(b,y,upper)
        return b
    def sub(a,b,l):
        if l>=40:raise ArithmeticError("depth")
        Y=pt(a,True)
        if 100*(min(Y)*b)**2<=17*(Q*T)**2:
            tally['radius']+=1;return
        X=pt(b,False)
        if any(i>j for i,j in zip(X,Y)): raise ArithmeticError('bad witness')
        if angle.evaluate(s.f,12,12,X,Y,a,b):
            tally['area']+=1;return
        h=(a+b)//2
        if not a<h<b:raise ArithmeticError("resolution")
        tally['split']+=1
        sub(a,h,l+1);sub(h,b,l+1)
    sub(T*41//100,T,0)
    tally['core']+=1
if __name__=="__main__":
    sector.dll=C.CDLL(sys.argv[1])
    sector.dll.predict.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_int,C.POINTER(C.c_double)]
    lo,hi=map(int,sys.argv[2:4])
    if not (0<=lo<hi<=stream.cores.primitive(12)):raise ValueError
    tally=Counter()
    t0=monotonic()
    for i,f in enumerate(stream.read(12,lo,hi),lo+1):
        proof(f,tally)
        if i%10000==0:print('progress',lo,i,dict(tally),round(monotonic()-t0,2),flush=True)
    if i!=hi or tally["core"]!=hi-lo or tally["core"]+tally["split"]!=tally["radius"]+tally["area"]:raise ArithmeticError("census")
    print('done',lo,hi,dict(tally),round(monotonic()-t0,2),flush=True)
