import math

def trial(a,b,c,t):
    # a,b,c radii, c=0 means wall; all t>0
    A=(a+b)*math.sqrt(a*b) if c==0 else math.sqrt(a*b*c*(a+b+c))
    h=math.sqrt(a*b) if c==0 else A/(a+b+c)
    H=A/math.pi+t*t/2-sum(u*u*math.atan(h/u)/math.pi for u in (a,b,c) if u)
    x,y,z=1/a,1/b,1/c if c else 0
    turns=[(x,y,z,1/h)]
    while turns:
        x,y,z,s=turns.pop()
        bend=x+y+z+2*s
        if bend*t>=1:continue
        H+=t*t-1/bend**2
        turns.extend(((x,y,bend,x+y+s),(x,z,bend,x+z+s),(y,z,bend,y+z+s)))
    return H/A

def walk():
    for t in [.2,.1,.05,.03,.02,.01,.005,.003,.002,.001]:
        ref=trial(1,1,0,t)
        print(t,"wall", *(round(trial(1,v,0,t)/ref,5) for v in [.95,.8,.6,.4,.25,.24,.2,.1,.05]),"triple",*(round(trial(a,b,c,t)/ref,5) for a,b,c in [(1,1,.25),(1,.25,.25),(.536,.536,.536),(1,.4,.21),(1,.7,.25),(1,1,.1)]))
if __name__=="__main__":walk()
