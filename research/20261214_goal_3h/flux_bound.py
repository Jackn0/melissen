"""Tests the outer-mesh boundary certificate. Numerics, not an interval proof."""
from schur import *
from flux import edge

def ringof(f,i):
    d=S.orientation(f)
    a=next(a for a,b in d if b==i)
    ring=[a]
    while d[i,ring[-1]]!=a:ring.append(d[i,ring[-1]])
    return ring

def trial(f,s,show=False):
    rs=S.evaluate(f,s,())[0]
    i=rs.index(min(rs))+3
    opts=list(alt(f,i))
    if not opts:return 'deg',None
    p,r,e=embed(f,s,rs)
    ring=ringof(f,i)
    if sum(((p[j]-p[i]).conjugate()*(p[k]-p[i])).imag for j,k in zip(ring,ring[1:]+ring[:1]))<0:ring=ring[::-1]
    w=stress(p,r,e)
    if min(w)<0:return 'neg',None
    m=len(r)
    we=dict(zip(e,w))
    def dr(f):
        z=collections.defaultdict(float)
        for face in f:
            a,b,c=face
            h=math.sqrt(r[a]*r[b]*r[c]/(r[a]+r[b]+r[c]))
            for edge in itertools.combinations(face,2):z[tuple(sorted(edge))]+=h
        return z
    rest=[t for t in f if i not in t]
    D=dr(rest)
    allD=dr(f)
    A=np.zeros(m,dtype=complex)
    c=np.zeros(m)
    for (j,k),h in we.items():
        if i in (j,k):
            u=j+k-i
            A[u]=h*(p[u]-p[i])/(r[i]+r[u])
            c[u]=h
    cmin=min(we[q]/allD[q] for q in we if i not in q)
    cfull=min(we[q]/D[q] for q in we if i not in q)
    er={}
    for tt in rest:
        a,b,k=tt
        h=math.sqrt(r[a]*r[b]*r[k]/(r[a]+r[b]+r[k]))
        for q in itertools.combinations(tt,2):
            l=tuple(sorted(q))
            er[l]=er.get(l,0)+h
    local=sorted(set(ring)|{i,0,1,2})
    fixed=sorted(set(range(m))-set(local))
    rr=np.array([r[k]/r[i] for k in ring])
    records=[]
    for _,g in opts:
        new=S.evaluate(g,s,())[0]
        z,rrr,_=embed(g,s,new)
        P=np.insert(z,i,p[i])
        R=np.insert(rrr,i,r[i])
        v=P-p
        b=R-r
        B0=np.dot(c,b+.5*b*b/r)-np.vdot(A,v).real
        def test(j,k):
            return .5*(abs(v[j]-v[k])**2+r[j]*r[k]*(b[j]/r[j]-b[k]/r[k])**2)/(r[j]+r[k])
        def flux(j,k):
            return edge(p[j],p[k],r[j],r[k],P[j],P[k],R[j],R[k],np.angle((P[k]-P[j])/(p[k]-p[j])))
        F=-.5*sum(flux(j,k) for j,k in zip(ring,ring[1:]+ring[:1]))
        ordinary=sum(D[q]*test(*q) for q in we if i not in q)
        if F<-1e-7*r[i]**2 or F>ordinary+1e-7*r[i]**2:raise ValueError((F,ordinary))
        actual=np.dot(R,R)-np.dot(r,r)
        energy=sum(we[q]*test(*q) for q in we if i not in q)
        assert abs(B0+energy-actual)<1e-6*r[i]**2
        def add(tt):
            x,y,z=(1/rrr[j] for j in tt)
            return 1/(x+y+z+2*math.sqrt(x*y+x*z+y*z))**2
        ins=max(add(t) for t in g[-2:])
        L=[q for q in we if i not in q and set(q)<=set(local)]
        exact=sum(we[q]*test(*q) for q in L)
        left=max(0,F-sum(D[q]*test(*q) for q in L))
        beta=min((we[q]/D[q] for q in we if i not in q and q not in L),default=0)
        bound=exact+left*beta
        def schur2(kappa):
            rest=np.zeros((m,m))
            rp=np.zeros((m,m))
            for q in we:
                if i in q: continue
                j,k=q
                for mat,t in ((rest,1.),(rp,r[j]*r[k])):
                    w0=t*(we[q]-kappa*D[q])/(r[j]+r[k])
                    mat[j,j]+=w0;mat[k,k]+=w0;mat[j,k]-=w0;mat[k,j]-=w0
            def ev(x,W):
                y=x.copy()
                if fixed:
                    y[fixed]=0
                    y[fixed]=np.linalg.solve(W[np.ix_(fixed,fixed)],-(W@y)[fixed])
                return .5*np.vdot(y,W@y).real
            return ev(v,rest)+ev(b/r,rp)+kappa*F
        sch=schur2(0.)
        improved=max(sch,schur2(cfull*.667),schur2(cfull*.98))
        res=np.array([B0, B0+exact, B0+bound, B0+sch, B0+improved, actual,ins, F,ordinary,energy,left])/r[i]**2
        records.append(res)
    return 'ok',(rr, np.array(records),cmin,cfull)

if __name__=='__main__':
    S.setup()
    for shape in ((1,1,1),(.05,.05,1),(.2,.7,1)):
        for n in range(3,12):
            B=[]
            for ix,f in enumerate(itertools.islice(S.roots(n),500)):
                key,z=trial(f,shape)
                if key=='ok':B.append(z[1])
            y=np.array(B)
            if y.size==0:continue
            h=(y[:,:,:6]+y[:,:,6:7]-1).max(axis=1)
            print(shape,n,'tested',len(B),'min high',y[:,:,:6].max(axis=1).min(axis=0).round(4),'min insert',h.min(axis=0).round(4),'losses',(h<-1e-7).sum(axis=0),flush=True)

