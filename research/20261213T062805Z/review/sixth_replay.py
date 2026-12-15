"""Independent 39-bit replay and direct unsorted positive-part checks for T and W."""
from pathlib import Path
import sys,subprocess,tempfile,signal,gzip,ast
from ten import expect,require

HERE=Path(__file__).resolve().parent
D=HERE.parent
A=D/'apex'
F=D/'four'
SRC=D/'search'


def run(args,lines=b'',timeout=60):
    r=subprocess.run(args,input=lines,capture_output=True,timeout=timeout)
    print(r.stdout.decode().strip(),flush=True)
    if r.stderr:print(r.stderr.decode(),flush=True)
    r.check_returncode()
    return r.stdout.decode().splitlines()


def build(src,exe,lib=False):
    flags=['-shared','-fPIC','-ftrapv'] if lib else ['-fsanitize=undefined','-fno-sanitize-recover=all']
    subprocess.run(['clang++','-std=c++17','-O3','-Wall','-Wextra',*flags,src,'-o',exe],timeout=60,check=True)


def apex(w,source="six",log="verify",rowcount=4,kinds=8):
    for scale in [36,39]:
        print("LARGE CORE B",scale,flush=True)
        txt=(D/'edge/dyadic.hpp').read_text().replace("int B=36",f"int B={scale}")
        (w/'dyadic.hpp').write_text(txt)
        (w/'six.cpp').write_text((A/f'{source}.cpp').read_text().replace("../edge/dyadic.hpp","dyadic.hpp"))
        build(w/'six.cpp',w/'six')
        rows=run([w/'six'])
        require(len(rows)==rowcount*kinds,"row count")
        boxes=0
        old=(A/f'{log}.log').read_text().splitlines()
        for i,r in enumerate(rows):
            tag,row,kind,cut,out,nat,mvt,depth,sec=r.split()
            require([tag,row,kind]==["OK",str(i//kinds),str(i%kinds)],"apex coverage")
            require(int(cut)+1==int(out)+int(nat)+int(mvt),"apex tree")
            boxes+=int(cut)+1
            if scale==36: require(r.split()[:-1]==old[i].split()[:-1],"apex same run")
        print("PASS apex scale",scale,"boxes",boxes,flush=True)


def wedge(w,p,tag=6):
    print("W direct checks",flush=True)
    build(F/'sector_guess.cpp',w/'wguess.so',True)
    txt=(SRC/f'wc{tag}.py').read_text()
    txt=txt.replace("ROOT=Path(__file__).resolve().parents[1]",f"ROOT=Path({str(D)!r})")
    i=txt.index("        for z,w in sorted(entries,reverse=True):")
    j=txt.index("        return True",i)
    txt=txt[:i]+"""        for x in {z for z,_ in entries if lo_tau<=z<=top}:
            gain=constant+slope*x+sum(w*(z-x) for z,w in entries if z>x)
            if gain<=0:return False
"""+txt[j:]
    (w/'directw.py').write_text(txt)
    rows=run([sys.executable,'-B',w/'directw.py',*map(str,range(3,11))],timeout=400)
    old=(SRC/f'wc{tag}.log').read_text().splitlines()
    if tag==6:old+=(SRC/'wc6_10.log').read_text().splitlines()
    completed=[r for r in rows if r.startswith("PASS")]
    ref=[r for r in old if r.startswith("PASS")]
    require(len(completed)==len(ref)==8,"W sizes")
    total=0
    for n,(line,base) in enumerate(zip(completed,ref),3):
        require(line.startswith(f"PASS {n} "),"W target")
        d=ast.literal_eval(line[line.index("{"):line.index("}")+1])
        require(line[:line.index("}")]==base[:base.index("}")],"W original tallies")
        require(d["maps"]==p[n] and d["maps"]+d["split"]==sum(d.get(k,0) for k in ("small","outside","gap0","gap2","gap8")),"W cover")
        total+=d["maps"]+d["split"]
    print("PASS W 3..10",sum(p[3:11]),"graphs",total,"leaves",flush=True)


def tri(w,p,tag=6):
    print("T direct checks",flush=True)
    txt=(SRC/f'tc{tag}_fast.cpp').read_text().replace('../atlas/fast.cpp',str(D/'atlas/fast.cpp'))
    i=txt.index("      sort(events,events+n);")
    j=txt.index("      if(ok)return extra",i)
    txt=txt[:i]+"""      bool ok=true;
      for(int j=0;j<n;j++){
          Z x=events[j].x;
          if(x<base_lo||x>top)continue;
          W gain=(base+W(m-1)*x)*V0;
          for(int k=0;k<n;k++)if(events[k].x>x)gain+=W(events[k].w)*(events[k].x-x);
          if(gain<=0){ok=false;break;}
      }
"""+txt[j:]
    (w/"direct.cpp").write_text(txt)
    build(w/"direct.cpp",w/'direct')
    total=0
    for n in range(4,10):
        with gzip.open(F/f'core{n}.jsonl.gz','rb') as fp:
            rows=run([w/'direct',str(n),str(p[n])],fp.read(),timeout=1050)
        ref=[r for r in (SRC/f'tc{tag}_fast.log').read_text().splitlines() if r.startswith('PASS')]
        require(len(ref)>=n-3,'T sizes')
        line=ref[n-4]
        require(rows[-1].split()[:-1]==line.split()[:-1],"T tallies")
        h=rows[-1].split()
        require(h[:3]==["PASS",f"m={n}",f"n={p[n]}"],"T target")
        require(int(h[3])+p[n]==sum(map(int,h[4:10])),"T cover")
        total+=int(h[3])+p[n]
    print("PASS T 4..9",sum(p[4:10]),"graphs",total,"leaves",flush=True)


def main():
    signal.alarm(1800)
    _,p=expect(10)
    mode=sys.argv[1] if len(sys.argv)>1 else 'awt'
    tag=int(sys.argv[2]) if len(sys.argv)>2 else 6
    require(tag in (6,8),'target')
    with tempfile.TemporaryDirectory() as d:
        w=Path(d)
        if "a" in mode:
            if tag==8:apex(w,"eight","eight",8,9)
            else:apex(w)
        if "w" in mode:wedge(w,p,tag)
        if "t" in mode:tri(w,p,tag)

if __name__=="__main__":main()
