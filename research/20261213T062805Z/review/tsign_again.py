"""Replay the T multipliers, checking identities and a changed precision/grid and event grouping."""
from fractions import Fraction as F
import signal,tempfile,subprocess
from pathlib import Path
from ten import require

ROOT=Path(__file__).resolve().parents[1]
S=ROOT/'search'

def algebra():
    # Rational identity on a product grid. Joint numerator degrees are all <= 20 per variable.
    count=0
    for i in range(1,24):
        for j in range(1,24):
            u,v=F(i+25,50),F(j+25,50)
            a=2*u/(1-u*u);b=2*v/(1-v*v)
            w=(1-u*v)/(u+v);z=(1-v)/u
            mu=(1-1/a/b)/2
            nu=lambda r:(1+r*r)/(4*r*r)-mu
            X=1/(2*b)-1/(2*a)
            require(mu==F(1,2)-(1-u*u)*(1+v)*z/(8*v),"mu")
            require(X==(a-1/a)/2-mu*a,"velocity")
            r=u*u;rd=nu(u)*r
            require(2*(a-a*r)*(X-a*rd)==4*(rd-mu*r)-2*(1-r),"anchor")
            M=mu/(1-w**4)
            A=nu(u)*u**4/(1-u**4);B=nu(v)*v**4/(1-v**4)
            require(M==(u+v)**4/(8*u*v*(1+u*u)*(1+v*v)),"M")
            require(A==u*u*(2*v+u*(1-v*v))/(8*v*(1+u*u)),"N")
            require(M-A-B==(u**3*v**3-2*u*u*v*v+u*u+3*u*v+v*v)/(4*(1+u*u)*(1+v*v)),"Delta")
            require(B*(w-v)==v*v*(2*u+v*(1-u*u))*((1+v)*z-2*v)/(8*(1+v*v)*(u+v)),"jump")
            require(A*(1-4*u**4/(1+u*u)**2)==nu(u)*u**4*(1+3*u*u)/(1+u*u)**3,"tail")
            R=1/u
            Q=lambda X:X**4/6+(F(1,3)-mu)*X**2+R*(R**2-1)*X/12
            require(Q(R)==R*R*nu(u),"Q1")
            Y=R+j
            require(Q(Y+1)/(Y+1)-Q(Y)/Y==(Y*(Y+1)+1)/2-mu,"Q")
            count+=1
    print("PASS exact identities",count,flush=True)
    # Generate L bends for (0,1,1) directly, independently of four-coefficient propagation.
    def count(a,b,c):
        from math import isqrt
        n=a*b+a*c+b*c
        h=isqrt(n)
        require(h*h==n,"radical")
        d=a+b+c+2*h
        return 0 if d>400 else 1+count(a,b,d)+count(a,c,d)+count(b,c,d)
    require(count(0,1,1)==363,"address count")
    require(F(228,10**6)**5 *400**7>1 and F(55,100)**10 * 400>1,"powers")
    require(F(399,400)*F(20,21)*F(43,42)/3 > F(58,100)*F(55,100),"integral")

grouped='''    for(size_t i=0;i<events.size();){
       Z t=events[i].r;
       if(t<T0.a)break;
       W jump=0,neg=0,coef=0;
       while(i<events.size()&&events[i].r==t){
          Event e=events[i++];
          jump+=e.j;
          neg+=min(0LL,e.j);
          coef+=e.q;
       }
       if(t<=S/16){
          W value=f-g*t+neg*S;
          if(value<=0){pending=t;return false;}
          best=min(best,checked(value>>B));
       }
       f+=jump*S+t*coef;
       g+=coef;
    }
'''

def replay():
    with tempfile.TemporaryDirectory() as path:
        p=Path(path)
        (p/'edge').mkdir();(p/'search').mkdir()
        for alt in (False,True):
            src=(ROOT/'edge/dyadic.hpp').read_text()
            if alt:src=src.replace('constexpr int B=36;','constexpr int B=38;')
            (p/'edge/dyadic.hpp').write_text(src)
            for f in ['tsign','tsmall']:
                name=f+'.cpp'
                txt=(S/name).read_text()
                if alt:
                    txt=txt.replace('i<32','i<64').replace('j<32','j<64').replace('I(S*i/32,S*(i+1)/32),I(S*j/16,S*(j+1)/16)','I(S*i/64,S*(i+1)/64),I(S*j/32,S*(j+1)/32)').replace('+1024','+4096')
                    if f=='tsign':
                        txt=txt[:txt.index('    for(auto k:events)')]+grouped+txt[txt.index('    margin=min(best,margin)'):]
                    require('I(S*i/64,S*(i+1)/64),I(S*j/32,S*(j+1)/32)' in txt,"changed grid")
                src=p/'search'/name
                src.write_text(txt)
                exe=p/f
                subprocess.run(['clang++','-std=c++17','-O3','-fsanitize=undefined','-fno-sanitize-recover=all',src,'-o',exe],timeout=90,check=True)
                out=subprocess.run([exe],timeout=180,check=True,capture_output=True).stdout
                if not alt:require(out==(S/(f+'.log')).read_bytes(),"replay mismatch")
                print("grid64,precision38,grouped" if alt else "exact log",f,out.splitlines()[-1].decode(),flush=True)

if __name__=="__main__":
    signal.alarm(720)
    algebra();replay()
