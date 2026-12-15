from raw import *

def find(start,end):
    setup()
    ts=param((60,60,60))
    for n in range(start,end+1):
        least=None
        for f in primitive(n):
            base=score(f,ts,n)[-1]
            metrics=[(score(h,ts,n)[-1]-base,score(g,ts,n)[-1]-base,e) for e,g,h in topology(f) if e[0]>=3 and min(e[2:])==2]
            row=max(metrics)
            least=min(least or (row[0],f,metrics),(row[0],f,metrics))
            if row[0]<-1.e-7:break
        print(n,"least",least,flush=True)
        topology.cache_clear()
        if least[0]<-1.e-7: break

if __name__=='__main__':find(*map(int,sys.argv[1:]))
