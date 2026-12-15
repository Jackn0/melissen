"""Exact rational certification for W and L root cores. No scientific libraries.
The optional C++ helper proposes witnesses; the saved witnesses suffice for replay.
"""
import ctypes as C, sys, gzip, json
from functools import lru_cache
from math import isqrt
from pathlib import Path
from collections import Counter
from heapq import heappop,heappush

Q=1<<36
T=1<<24

def ceil(x,y): return (x+y-1)//y

def multiply(x,y,lo,hi):
    return (x*(lo if x>=0 else hi),y*(hi if y>=0 else lo))

def verify_sign(factors,upper):
    # Real and imaginary parts of product, enclosed by integer intervals.
    a=b=1
    c=d=0
    for h,H,v in factors:
        lo,hi=multiply(a,b,h,H)
        l,r=multiply(c,d,h,H)
        a,b,c,d=lo-d*v,hi-c*v,l+a*v,r+b*v
        if upper:
            if c<0:return False
        elif d<0:return True
    return upper and c>0

def library():
    dll=C.CDLL(str(Path(__file__).resolve().parent/'sector_guess.so'))
    dll.predict.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_int,C.POINTER(C.c_double)]
    return dll

class Solver:
    def __init__(self,n,f,axis=2,strip=False):
        self.n=n
        p=[0,1,2]
        p[2],p[axis]=p[axis],p[2]
        self.f=[tuple(sorted(p[q]-3 if q<3 else q-3 for q in face)) for face in f]
        self.pin=-1 if strip else next(j for i,k,j in self.f if k==-2)
        self.terms=[[] for _ in range(n)]
        for face in self.f:
            for p,i in enumerate(face):
                if i>=0:self.terms[i].append(tuple(v for v in face if v!=i))
        self.flat=(C.c_int*(3*len(f)))(*(x+3 for face in self.f for x in face))
        self.buf=(C.c_double*n)()

    def factors(self,X,i,y):
        a=X[i]
        for p,q in self.terms[i]:
            if q==-2:yield 0,0,1
            elif q==-1:yield a*y,a*y,Q*T
            elif p<-1:yield a,a,X[q]
            elif p==-1:
                b=X[q]
                h=isqrt(Q*Q*T*T+y*y*(a*a+b*b))
                yield a*h,a*(h+1),b*Q*T
            else:
                b,c=X[p],X[q]
                h=isqrt(a*a+b*b+c*c)
                yield a*h,a*(h+1),b*c

    def check(self,X,y,upper):
        if len(X)!=self.n or min(X)<=0 or (self.pin>=0 and X[self.pin]!=Q):
            raise ArithmeticError("witness size")
        for i in range(self.n):
            if i!=self.pin and not verify_sign(self.factors(X,i,y),upper):
                raise ArithmeticError(('angle sign',self.f,i,y,upper,X))

    def make(self,y,upper):
        sign=1 if upper else -1
        if dll.predict(self.n,len(self.f),self.flat,self.pin,y/T,sign,self.buf):
            raise ArithmeticError(('guess',self.f,y,upper))
        return tuple(round(x*Q) for x in self.buf)

def load(n):
    import cores
    return cores.read(n)

def strip(n,write):
    graphs=load(n)
    with gzip.open(f'axis{n}.gz','wt' if write else 'rt') as data,open(f'axis{n}.in','w') as coeff:
        print(n,len(graphs),file=coeff)
        for f in graphs:
            lows=[];ups=[]
            for k in range(3):
                z=Solver(n,f,k,True)
                if write:
                    X,Y=z.make(T,False),z.make(T,True)
                    print(*X,*Y,file=data)
                else:
                    row=tuple(map(int,next(data).split()))
                    X,Y=row[:n],row[n:]
                z.check(X,T,False)
                z.check(Y,T,True)
                if any(x>y for x,y in zip(X,Y)): raise ArithmeticError("order")
                # Axis coefficient is 1/(normalized radius).
                lows.append([Q**3//(q*q) for q in Y])
                ups.append([ceil(Q**3,q*q) for q in X])
            print(*(x for face in f for x in face),file=coeff)
            for i in range(n):
                a,b,c=[arr[i] for arr in lows]
                e,g,h=[arr[i] for arr in ups]
                radial=Q*Q+2*(a*b+b*c+c*a)-e*e-g*g-h*h
                print(a,b,c,isqrt(max(0,radial)),file=coeff)
        if not write and data.read():raise ArithmeticError('extra witnesses')
    print("strip",n,len(graphs),flush=True)

if __name__=='__main__':
    if sys.argv[1]=='generate':dll=library()
    for arg in sys.argv[2:]:strip(int(arg),sys.argv[1]=='generate')
