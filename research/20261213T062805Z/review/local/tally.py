"""Check run logs and independently reconstruct integer input for covered L maps."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
from contextlib import redirect_stdout
import io,sys
from coeff import record,expect,require
from build import make
HERE=Path(__file__).resolve().parent


def summary(m):
    size=expect(m)[1][m]
    data=io.StringIO()
    with redirect_stdout(data):record(m)
    print('checked input',m,sha256(data.getvalue().encode()).hexdigest())
    lines=(HERE/f'm{m}.log').read_text().splitlines()
    require(len(lines)==2*size+1 and lines[-1]==f'PASSED {m} 0 {size}',"incomplete")
    count=Counter()
    for i in range(size):
        for j,name in enumerate(['LARGE','SMALL']):
            words=lines[2*i+j].split()
            require(words[:3]==[name,str(m),str(i)],"wrong index")
            p={a:int(b) for w in words[3:] for a,b in [w.split('=')] if a!='sec'}
            require(4*p['ok']==3*p['attempts']+(128 if j else 32),"bad cover")
            if j:
                require(p['low']==10 and p['high']==36,"cutoff")
                for tag in ['sweeps','boxes','atoms']:count[tag]+=p[tag]
            else:
                require(p['margin-unit']>0,"rounded diagnostic margin")
                count['events']+=p['events']
            count[name]+=p['ok']
    print('PASS',m,size,'rooted maps',dict(count))


if __name__=='__main__':
    print('C++ sha256',sha256(make().encode()).hexdigest())
    for m in map(int,sys.argv[1:]):summary(m)
