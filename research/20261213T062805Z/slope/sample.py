import numpy as np
import sys
sys.path.insert(0,'balance')
from coupled import tree,ang,root
def calc(K,B=2000):
 K=np.array(K)/root(*K)
 gap=ang(K)[3]
 r=tree(K,1/B)[::-1]**2
 i,n=np.unique(r,return_counts=True)
 n=n[::-1];v=i[::-1]
 l=n.cumsum()-n
 A=gap-np.r_[0,np.cumsum(r)][l]+v*(l+.5)
 low=2*v*(l+.5)/A;high=2*v*(l+n+.5)/A
 b=1/np.sqrt(v)
 print(K,len(r),[(round(low[(b>=k)&(b<4*k)].min(),5),round(high[(b>=k)&(b<4*k)].max(),5)) for k in [10,25,50,100,250,500]])
for shape in [(1,1,1),(0,1,1),(1,2,3),(0,1,9),(0,1,100),(0,1,1000)]:
 calc(shape)
