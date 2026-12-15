"""Independent UBSan replay of review/local, keeping all temporary files here."""
from pathlib import Path
import hashlib,os,sys,subprocess,tempfile,re
from contextlib import redirect_stdout
import io
ROOT=Path(__file__).resolve().parents[1]
LOCAL=ROOT/'review'/'local'
HERE=ROOT/'search'
sys.path.insert(0,str(LOCAL))
from build import make
from coeff import record,expect

def replay(ms):
   src=make()
   print('source',hashlib.sha256(src.encode()).hexdigest(),flush=True)
   with tempfile.TemporaryDirectory(dir=HERE) as temp:
      p=Path(temp);cpp=p/'check.cpp';exe=p/'check'
      cpp.write_text(src)
      e=os.environ.copy();e['TMPDIR']=str(p)
      cmd=['clang++','-std=c++17','-Wall','-O3','-fsanitize=undefined','-fno-sanitize-recover=all',str(cpp),'-o',str(exe)]
      subprocess.run(cmd,check=True,env=e,timeout=60)
      for m in ms:
         data=io.StringIO()
         with redirect_stdout(data):record(m)
         txt=data.getvalue();n=expect(m)[1][m]
         print('input',m,hashlib.sha256(txt.encode()).hexdigest(),flush=True)
         for i in range(n):
            result=subprocess.run([exe,str(m),str(i),str(i+1)],text=True,input=txt,capture_output=True,timeout=900,check=True)
            lines=result.stdout.splitlines()
            assert len(lines)==3 and lines[-1]==f'PASSED {m} {i} {i+1}',result.stdout
            expected=(LOCAL/f'm{m}.log').read_text().splitlines()
            for j,line in enumerate(lines[:2]):
               row=line.split(' sec=')[0]
               assert row==expected[2*i+j].split(' sec=')[0],line
               print(row,flush=True)
         print('checked all',n,'maps, m=',m,flush=True)
if __name__=='__main__':
    replay(list(map(int,sys.argv[1:])))
