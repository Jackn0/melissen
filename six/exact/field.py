"""Exact arithmetic in a real multiquadratic field. No floating arithmetic."""
from fractions import Fraction as Q
from math import isqrt
from functools import total_ordering

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))

def mul(a,b,products):
    """Each coordinate indexes a subset of the square roots by its bit mask."""
    out=[Q(0)]*len(a)
    for i,x in enumerate(a):
        if not x:continue
        for j,y in enumerate(b):
            if y:
                out[i^j]+=x*y*products[i&j]
    return tuple(out)

def times(a,d):
    return tuple(x*d for x in a)

def inverse(a,products):
    n=len(a)//2
    if not n:return (Q(1)/a[0],)
    x,y=a[:n],a[n:]
    p=mul(x,x,products)
    q=times(mul(y,y,products),products[n])
    z=inverse(sub(p,q),products)
    return mul(x,z,products)+times(mul(y,z,products),-1)

def sign(a,products):
    n=len(a)//2
    if not n:return (a[0]>0)-(a[0]<0)
    x,y=a[:n],a[n:]
    u=sign(x,products); v=sign(y,products)
    if not u:return v
    if not v or u==v:return u
    # Opposite signs. Compare the squares in the field of half the dimension.
    return u*sign(sub(mul(x,x,products),times(mul(y,y,products),products[n])),products)

class Field:
    def __init__(self,radicands):
        self.base=[]
        self.products=[1]
        for q in radicands:
            if q<=0:raise ValueError('expected positive radicands')
            if self.match(q) is not None:continue
            # D = numerator(q) * denominator(q) has the desired square class.
            # Remove easy square factors to make displayed expressions shorter.
            d=q.numerator*q.denominator
            for k in [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47]:
                while d%(k*k)==0:d//=k*k
            self.base.append(d)
            self.products += [u*d for u in self.products]
        self.size=len(self.products)
    def match(self,q):
        # Test whether q/product is a rational square without factoring q.
        for i,d in enumerate(self.products):
            t=q.numerator*q.denominator*d
            v=isqrt(t)
            if v*v==t:return i,Q(v,q.denominator*d)
        return None
    def sqrt(self,q):
        j,t=self.match(q)
        a=[Q(0)]*self.size
        a[j]=t
        return Number(self,tuple(a))
    def __call__(self,x):
        if isinstance(x,Number):
            if x.field is not self:raise TypeError('different fields')
            return x
        if not isinstance(x,(int,Q)):raise TypeError('rational numbers only')
        return Number(self,(Q(x),)+(Q(0),)*(self.size-1))
    def decode(self,a):
        if type(a) is not list or len(a)!=self.size or any(type(x) is not str for x in a):
            raise ValueError('invalid field coordinates')
        return Number(self,tuple(map(Q,a)))

@total_ordering
class Number:
    __slots__=('field','a')
    def __init__(self,f,a):
        self.field,self.a=f,a
    def __add__(self,b):return Number(self.field,add(self.a,self.field(b).a))
    __radd__=__add__
    def __neg__(self):return Number(self.field,times(self.a,-1))
    def __sub__(self,b):return Number(self.field,sub(self.a,self.field(b).a))
    def __rsub__(self,b):return self.field(b)-self
    def __mul__(self,b):
        if isinstance(b,(int,Q)):return Number(self.field,times(self.a,b))
        return Number(self.field,mul(self.a,self.field(b).a,self.field.products))
    __rmul__=__mul__
    def __truediv__(self,b):
        if isinstance(b,(int,Q)):return self*(Q(1)/b)
        return self*Number(self.field,inverse(self.field(b).a,self.field.products))
    def __rtruediv__(self,b):return self.field(b)/self
    def __pow__(self,n):
        if n<0:return (1/self)**(-n)
        if not n:return self.field(1)
        if n==1:return self
        half=self**(n//2)
        return half*half*self if n%2 else half*half
    def __eq__(self,b):return self.a==self.field(b).a
    def __lt__(self,b):return sign((self-b).a,self.field.products)<0
    def coords(self):return list(map(str,self.a))
    def __str__(self):
        terms=[]
        for a,r in zip(self.a,self.field.products):
            if not a:continue
            prefix=(' - ' if a<0 else ' + ') if terms else ('-' if a<0 else '')
            if r==1:term=str(abs(a))
            else:term=('' if abs(a)==1 else str(abs(a))+'*')+f'sqrt({r})'
            terms.append(prefix+term)
        return ''.join(terms) or '0'

