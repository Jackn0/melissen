"""Generate the L-core verifier, sharing the checked fixed-point projection code."""
import hashlib,subprocess,sys,os,tempfile
from pathlib import Path
LOCAL=Path(__file__).resolve().parent
SEARCH=LOCAL.parents[1]/'search'
def section(name,digest):
    raw=(SEARCH/('octa_'+name+'.cpp')).read_bytes()
    if hashlib.sha256(raw).hexdigest()!=digest:raise ValueError('base version '+name)
    return raw.decode()
def make():
    src=section('project','dcb8bccde77f2a20715c7733e7b580298e59a6074c0ae46a924e4eb37a4310ac')
    fin=section('finite','d4ce2a55c5e610b14d24bf7e42e495b6657fdf678efa287377ec30165fa90ba6')
    src=src[:src.index('array<Tri,10> start')]+(LOCAL/'initial.inc').read_text()+src[src.index('I weight('):src.index('#ifndef OMIT_PROJECTED_MAIN')]
    src+=fin[fin.index('struct Z {'):fin.index('int main()')]+(LOCAL/'driver.inc').read_text()
    def sub(a,b,n=1):
        nonlocal src
        if src.count(a)!=n:raise ValueError('edit count '+repr(a))
        src=src.replace(a,b)
    sub('T=2048','T=1024')
    sub('(11+4)','(10+4)')
    sub('))).a+U;\n  I lam=su(2*U)-U;', '))).a+map0.n*U;\n  I lam=map0.lam; if(lam==0)return U;')
    sub('assert(w<U);return w;', 'return min(w,U);')
    sub('array<Set,10> roots;', 'int ng=map0.ng, nr=ng+2*map0.m;vector<Set> roots(nr);')
    sub('for(int j=0;j<10;j++)roots', 'for(int j=0;j<nr;j++)roots')
    sub('for(int j=0;j<10;j++){\n      auto r=', 'for(int j=0;j<nr;j++){\n      auto r=')
    sub('for(int j=0;j<10;j++){\n       I wt=j==2||j==3?w:ONE;\n       expand(roots[j],j>=4,wt,wt);',
        'for(int j=0;j<nr;j++){\n       I wt=j>=ng-2&&j<ng?w:ONE;\n       permute_center(roots[j]);expand(roots[j],j>=ng,wt,wt);')
    sub('if(mu(f.qhi,U+err)>2*KMAX*U)return false;', '''I top=mu(f.qhi,U+err);
       if(9*top>T*U)return false;
       // First term D_1 <= q ((1+u)^2+1) for every genuine address.
       I topu=du(mu(f.uhi,U+err),U-err);
       if(mu(top,ux(U+topu)+U)>T*U)return false;''')
    sub('if(level>=3&&calc', 'if(level>=2&&calc')
    sub('assert(k<=3*U);','if(k>3*U)return pos(signedV(v)-(pi4+pi4-alt(V(1)/v)))/sq(v);')
    sub('flat=0;slope=2*(2*U-w);','int ng=map0.ng;flat=0;slope=(2*map0.m-ng+2)*U-2*w;')
    sub('for(int j=0;j<10;j++){\n      Tri t=j<4?G[j]:A[j];\n      I fact=2*(j<2?U:j<4?w:-U);',
        'for(int j=0;j<ng+2*map0.m;j++){\n      Tri t=j<ng?G[j]:A[j];\n      I fact=2*(j<ng-2?U:j<ng?w:-U);')
    return src

if __name__=='__main__':
    if len(sys.argv)==1:print(make());sys.exit()
    with tempfile.TemporaryDirectory() as folder:
        cpp=Path(folder)/'verify.cpp'
        exe=Path(folder)/'verify'
        cpp.write_text(make())
        flags=['-fsanitize=undefined','-fno-sanitize-recover=undefined'] if 'UBSAN' in os.environ else ['-ftrapv']
        subprocess.run(['clang++','-std=c++17','-O3','-Wall',*flags,cpp,'-o',exe],check=True,timeout=60)
        data=subprocess.run([sys.executable,'-B',LOCAL/'coeff.py',sys.argv[1]],capture_output=True,check=True,timeout=120)
        subprocess.run([exe,*sys.argv[1:]],input=data.stdout,timeout=int(os.getenv('LIMIT','2500')),check=True)
