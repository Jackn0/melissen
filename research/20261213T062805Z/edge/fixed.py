"""Lightweight basis for a candidate strip certificate. Numeric hypothesis step only."""
import lp
import numpy as np
def grouped(a,b,y,z,x,deg):
    R=a+b-1
    d=a-b
    K=[(x*(y+z))*(R**i)*(d**(2*j)) for i in range(deg+1) for j in range((deg-i)//2+1)]
    K+=[(x*(y-z)*d)*(R**i)*(d**(2*j)) for i in range(deg) for j in range((deg-1-i)//2+1)]
    K+=[2*x*(y+z)*(y*y+z*z)]
    return np.array(K).T
def prepare():
    lp.basis=grouped
    lp.terms=lambda deg:range(grouped(*([np.ones(1)]*5),deg).shape[1])
if __name__=='__main__':
    prepare()
    for d in (2,3,4,5,6):
        c=lp.solve(1/9,d,36)
        print(d,c)

