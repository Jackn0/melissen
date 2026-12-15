from flux_bound import *
if __name__=='__main__':
    S.setup()
    shape=(.2,.7,1)
    for ix,f in enumerate(itertools.islice(S.roots(10),500)):
        key,z=trial(f,shape)
        if key=='ok' and (z[1][:,5]+z[1][:,6]-1).max()<0:
            print("case", ix,f)
            print(z)
            r=S.evaluate(f,shape,())[0]
            print(r)
            print("old",sum(y*y for y in r))
            i=r.index(min(r))+3
            print("rim",ringof(f,i))
            for ring,g in alt(f,i):
                x=S.evaluate(g,shape,())[0]
                k=shape+tuple(1/y for y in x)
                def add(tt):
                    a,b,c=(k[l] for l in tt)
                    return 1/(a+b+c+2*math.sqrt(a*b+b*c+a*c))
                a=[add(tt) for tt in g]
                print("new",sum(y*y for y in x)+max(a[-2:])**2,max(a[-2:]),"best add", max(a),"best",sum(y*y for y in x)+max(a)**2)
            for q in (1.,.9,.8,.6,.4,.2,.1,.05,.02):
                t=q*min(r)
                print("threshold",q,[round((S.evaluate(g,shape,(t,))[1][0]-S.evaluate(f,shape,(t,))[1][0])/min(r)**2,7) for _,g in alt(f,i)])
