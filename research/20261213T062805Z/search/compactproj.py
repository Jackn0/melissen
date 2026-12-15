from stripproj import *
from six import six
def forest(roots,costs,K):
    lo,hi=K
    q=[(v,0.,w) for v,w in zip(roots,costs)]
    faces=Counter()
    while q:
        v,x,m=q.pop()
        a,b,c=sorted(v);d=bend(a,b,c)
        if d>lo:
            weight=1. if lo==hi else (min(hi,d)-max(lo,x))/(hi-lo)
            faces[(a,b,c)]+=m*weight
        if d<=hi:q.extend((w,d,m) for w in child(a,b,c))
    return basis(faces)
def compact(q,p,K):
    G,A,w=six(q,p)
    return forest(G,[1,1,w,w],K),forest(A,[1]*6,K)
def compare(q,p,K,J=90):
    f,g=compact(q,p,K)
    L=np.geomspace(.01*K[-1],20*K[-1],70)
    out=[]
    for w,z,e in [(0.,0,0),(1.,0,0),(.5,.5,0),(.5,.125,.125),(.1,0,0),(.75,.1,0),(.5,0,0),(.3,.1,0)]:
        X=probe(f,L,w,z,e,J=J)
        Y=probe(g,L,w,z,e,J=J)
        out.append(round(float(min(Y/X)),5))
    return [[len(f[0]),len(g[0])],round(float(sum(g[3])/sum(f[3])),5)]+out
if __name__=='__main__':
 for p,q in [(0,0),(.5,2),(0,1),(.3,1),(.5,.1),(0,.4)]:
    for K in [(4,8),(5,15),(5,20),(5,30),(10,40),(30,50)]:
        print(p,q,K,compare(q,p,K),flush=True)
