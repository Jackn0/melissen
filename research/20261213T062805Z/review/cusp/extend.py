"""Right-hand exponent continuation by positive-area interval renewal and mixed derivative testing."""
from weights import compile_src,measures,combine,base,SRC
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import tempfile,subprocess,argparse,hashlib
from fractions import Fraction as Q
C=base.parent.parent/'chamber'
dest=base/'extended'
def require(b):
    if not b:raise ValueError("unsatisfied claim")
def replace(p,changes):
    s=p.read_text()
    for a,b in changes.items():
        require(s.count(a)==1)
        s=s.replace(a,b)
    return s
def programs(folder,extra=()):
    for name,src in [('fixed.hpp',base),('mass.cpp',base),('hs_dyadic.hpp',SRC),('ab.hpp',C),('param.cpp',C),('farparam.hpp',C)]:
        (folder/name).write_bytes((src/name).read_bytes())
    inp=replace(base/'lambda.cpp',{
      'positive[0][k-1]*Q*rat(k+1,k)':'positive[0][k-1]*Q*rat(k+2,k)',
      'all[p-1]*X:sq(Y)':'all[p-1]*X:sq(Y)*Y',
      'I td=ts*(2*L0+3+2/(2*s-1));':'I td=t2*(2*L0+3+rat(2,3));',
      'I dd=N*PI*pw(r).first/((s-1)*(2*s-1))*(2*L0+3+2/(2*s-1)+1/(s-1));':'I dd=d2*(2*L0+4+rat(2,3));',
      'a>=1305686728000LL&&b<=2*P':'a>=2*P&&b<=2200000000000LL',
    })
    (folder/'over.cpp').write_text(inp)
    (folder/'upper.cpp').write_text(replace(SRC/'hs_convert.cpp',{
       'v.a<0||v.b>16*S':'v.a< -16*S||v.b>16*S',
       's0<1300000000000LL||s1>2*SCALE':'s0<2*SCALE||s1>2200000000000LL'
    }))
    (folder/'param.hpp').write_text(replace(C/'param.hpp',{
       '1305686728000<=s0&&s0<=s1&&s1<=2*PREC':'2*PREC<=s0&&s0<=s1&&s1<=2200000000000LL'
    }))
    g=compile_src(folder,'gen',folder/'over.cpp','-DTERMS=640','-DORDER=14',*extra)
    m=compile_src(folder,'bin',folder/'upper.cpp',*extra)
    v=compile_src(folder,'verify',folder/'param.cpp',*extra)
    return g,m,v
def constants():
    w=Q(157,10)
    require((3+Q(144,100)*w*w+Q(25,10)*w+(16+Q(549,100)*w)*w*w/2+Q(196,100)*w**4/12)<Q(38,100)*w**4)
    require(Q(38,100)*(1+3/w+3/w**2)/(1-Q(64,6500000))<Q(46,100))
    require(Q(12,1000)*(Q(4,3)**6)<Q(8,100))
def grid(n):
    lo=2*10**12
    end=2200000000000
    seg=[lo+(end-lo)*k//n for k in range(n+1)]
    return [(seg[k],seg[k+1],seg[k+2 if k+2<=n else k-1]) for k in range(n)]
def main():
    p=argparse.ArgumentParser()
    p.add_argument('numbers',nargs='*',type=int)
    p.add_argument('--out',type=Path,default=dest)
    p.add_argument('--all',action='store_true')
    p.add_argument('--n',type=int,default=100)
    p.add_argument('--jobs',type=int,default=2)
    p.add_argument('--sanitize',action='store_true')
    p.add_argument('--verify',action='store_true')
    p.add_argument('--generate',action='store_true')
    args=p.parse_args()
    constants()
    parts=grid(args.n)
    ids=list(range(args.n)) if args.all else args.numbers
    todo=[(f'{i:03d}',*parts[i]) for i in ids]
    out=args.out
    out.mkdir(exist_ok=True)
    if args.all and not args.verify:(out/'manifest.txt').write_text(''.join(f'{n} {a} {b} {c}\n' for n,a,b,c in todo))
    with tempfile.TemporaryDirectory() as td:
        q=Path(td)
        gen,bins,ab=programs(q,('-fsanitize=undefined','-fno-sanitize-recover=all') if args.sanitize else ())
        if not args.verify:
            with ThreadPoolExecutor(args.jobs) as exe:
                tasks={}
                for i,a,b,c in todo:
                    for k in (a,b,c):
                        if k not in tasks:tasks[k]=exe.submit(measures,q,gen,bins,k,k)
                for i,a,b,c in todo:
                    h=out/(i+'.headtmp');d=out/(i+'.datatmp')
                    combine(*(tasks[k].result() for k in (a,b,c)),h,d)
                    d.replace(out/(i+'.dat'));h.replace(out/(i+'.hdr'))
                    print('built',i,a,b,c,flush=True)
        if args.generate:return
        def verify(record):
            i,a,b,c=record
            h=out/(i+'.hdr');d=out/(i+'.dat')
            require(list(map(int,h.read_text().split()[:2]))==[a,b])
            digest=hashlib.sha256(h.read_bytes()+d.read_bytes()).hexdigest()
            r=subprocess.run([str(ab),str(h),str(d)],capture_output=True,timeout=180,text=True)
            ok=r.returncode==0 and 'PASS ab boxes' in r.stdout
            print('PASS' if ok else 'FAIL',i,a,b,digest,' '.join((r.stdout+r.stderr).split()),flush=True)
            return ok
        with ThreadPoolExecutor(args.jobs) as exe:
            require(all(list(exe.map(verify,todo))))
if __name__=='__main__':main()
