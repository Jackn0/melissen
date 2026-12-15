from pathlib import Path
import subprocess
base=Path('../review/cusp')
p=Path('mass_local.cpp')
q=Path('mass_fixed.hpp')
q.write_text((base/'fixed.hpp').read_text().replace('B=46','B=48'))
s=(base/'mass.cpp').read_text()
s=s.replace('#include "fixed.hpp"','#include "mass_fixed.hpp"')
s=s.replace('for(int g=0;g<32;g++)for(int i=1;i<M;i++){','for(int g=0;g<40;g++)for(int i=M-1;i>0;i--){')
p.write_text(s)
command='c++ -std=c++17 -O2 -g0 -Wall -Wextra -DORDER=18 -DTERMS=1440 -fsanitize=undefined -fno-sanitize-recover=undefined mass_local.cpp -o mass_local'.split()
subprocess.run(command,check=True)
f=Path('mass_local.dat')
with f.open('w') as out:
 subprocess.run(['./mass_local'],stdout=out,check=True)
def load(p):
 return [tuple(map(int,r.split())) for r in p.read_text().splitlines()]
new=load(f)
old=load(base/'mass.dat')
if len(new)!=len(old):raise ValueError("size")
same=inc=overlap=0
for a,b in zip(old,new):
 if max(abs(i-j) for i,j in zip(a[:4],b[:4]))>1:raise ValueError("coords")
 same+=a[4:]==b[4:]
 inc+=a[4]<=b[4] and a[5]>=b[5]
 if not max(a[4],b[4])<=min(a[5],b[5]):raise ValueError("disjoint")
 overlap+=1
print('compared rows',len(new),'mass intervals equal',same,'new contained',inc,'overlap',overlap)

from fractions import Fraction as Q
# Gaussian integer matrices represented by pairs in two times the actual matrix.
def add(x,y):
 return x[0]+y[0],x[1]+y[1]
def mul(x,y):
 return x[0]*y[0]-x[1]*y[1],x[1]*y[0]+x[0]*y[1]
def prod(A,B):
 def entry(i,j):
    a,b=add(mul(A[2*i],B[j]),mul(A[2*i+1],B[2+j]))
    if a%2 or b%2:raise ValueError('half-integrality')
    return (a//2,b//2)
 return tuple(entry(i,j) for i in range(2) for j in range(2))
def T(j):
 if not j:return ((2,0),(0,0),(0,-2),(2,0))
 return ((1,-j),(0,2),(-j,0),(3,j))
def corners(A):
 for w in [(-1,1),(0,0),(1,1)]:
    x,y=add(mul(A[0],w),A[1])
    u,v=add(mul(A[2],w),A[3])
    s=u*u+v*v
    yield Q(y*u-x*v,s),1+Q(x*u+y*v,s)
def cells(A,last):
 x,y=zip(*corners(A))
 if max(max(x)-min(x),max(y)-min(y))<=Q(39,10000):
    yield min(x),max(x),min(y),max(y)
    return
 for j in [-1,0,1]:
    if j!=last:yield from cells(prod(A,T(j)),j)
 yield from cells(prod(A,T(last)),last)
A=((2,0),(0,0),(0,0),(2,0))
count=0
for i,row in enumerate(cells(A,0)):
  for z in [new[i],old[i]]:
    for j,r in enumerate(row):
      v=(10**12)*r-z[j]
      if not (0<=(-v if j%2 else v)<=2):raise ValueError(('coord',i,j,r,z[j]))
  count+=1
if count!=len(old):raise ValueError('row count')
print('rational exact corner enclosures',count,'different outward rounding rows',sum(a[:4]!=b[:4] for a,b in zip(old,new)))
