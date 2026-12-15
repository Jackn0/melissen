from flux_bound import *
from obstruction import erase
def bip(m):
    return ((0,1,3),(0,3,4),(0,4,2),(2,4,5),(2,5,1),(1,5,6),(1,6,3))+tuple((3,j,j+1 if j<m+2 else 4) for j in range(6,m+3))+((4,m+2,5),)+tuple((5,j,j-1) for j in range(m+2,6,-1))
def sample(f,shape):
    r=S.evaluate(f,shape,())[0]
    x=r.index(min(r))+3
    ring=tuple(ringof(f,x))
    if len(ring)!=4:return 1,None
    value=sum(y*y for y in r)
    data=[]
    for g in erase(f,len(r)+3,x,ring):
        u=S.evaluate(g,shape,())[0]
        k=shape+tuple(1/y for y in u)
        def add(tt):
            a,b,c=(k[l] for l in tt)
            return 1/(a+b+c+2*math.sqrt(a*b+b*c+a*c))
        q=max(add(t) for t in g[-2:])
        new=sum(y*y for y in u)+q*q
        data.append((new-value)/min(r)**2)
    return max(data),(x,ring,data)
if __name__=='__main__':
    S.setup()
    for n in range(7,24):
        z=(100.,)
        for i in range(1,17):
            for j in range(1,17):
                shape=(i/8,j/8,1.)
                score,d=sample(bip(n),shape)
                if score<z[0]:z=score,shape,d
        print(n,z,flush=True)
