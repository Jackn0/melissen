from plane import *
from random import random,seed
seed(413)
def probe(t,mode=0):
    r1=(1-t/2)**2
    fail=[]
    if mode==1:p=1
    for k in range(80000):
        a,b,c=sorted((t+(r1-t)*random() for _ in range(3)),reverse=True)
        if mode==1:a=1
        if mode==1:ang=(random()-.5)*pi+pi/2
        else: ang=random()*2*pi
        v,z=g(t,a,b,c,ang)
        if v<0:fail.append((v,a,b,c,ang,z))
    return sorted(fail)
if __name__=='__main__':
 for t in [.23,.2,.19,.18,.16667,.15,.125,1/9]:
    for m in [0,1]:
       pts=probe(t,m)
       print(t,m,len(pts),*[tuple(round(x,5) for x in z) for z in pts[:1]],flush=True)
