"""Read-only rerun of regression tests, archived examples and extreme cases.

Run from the main experiment directory with
    python3 -B review/replay_algorithm.py [optional-python-executable ...]

All generated files go under a temporary directory. The independent five-case
verifier in example_check.py can also be run by itself.
"""
from fractions import Fraction as Q
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import xml.etree.ElementTree as XML

from example_check import CASES, ROOT, check, verify


def reject_changes():
    """Recompute the public digest so each negative test reaches the math."""
    name=CASES[0][0]
    archive=ROOT/'algorithm'/('demo-'+name)
    # First item selects layout or certificate. Subsequent items are the
    # nested field to change, the substitute value and the expected exception.
    trials=(
        (0,('disks',1,'contacts'),[-3,-1,0],'strict priority'),
        (0,('disks',4,'contacts'),[-3,0,1],'equal priorities must use creation order'),
        (0,('vertices',2,1),'2.40001','printed triangle'),
        (0,('disks',2,'x'),'4.23','printed coordinates'),
        (1,('symbolic_layout','formulas',4,'coefficients',4),3,'branch parallel'),
        (1,('greedy_area',),['4.86999','4.87000'],'greedy area'),
        (1,('coverage_bounds','rational_witness_gap_upper'),'0','witness gap'),
        (1,('coverage_bounds','wall_upper'),'0.4','wall bound'),
    )
    with TemporaryDirectory(prefix='triangle-negative-') as tmp:
        out=Path(tmp)/'algorithm'/archive.name
        out.mkdir(parents=True)
        (out/'layout.svg').write_bytes((archive/'layout.svg').read_bytes())
        for selector,keys,value,label in trials:
            data=json.loads((archive/'layout.json').read_text())
            cert=json.loads((archive/'certificate.json').read_text())
            target=(data,cert)[selector]
            for key in keys[:-1]:
                target=target[key]
            target[keys[-1]]=value
            raw=json.dumps(data,sort_keys=True,separators=(',',':')).encode()
            cert['layout_sha256_canonical_json']=sha256(raw).hexdigest()
            (out/'layout.json').write_bytes(raw)
            (out/'certificate.json').write_text(json.dumps(cert))
            try:
                verify(*CASES[0],base=Path(tmp))
            except ArithmeticError as err:
                check(str(err)==label,'unexpected rejection '+str(err))
            else:
                raise ArithmeticError('undetected change '+label)
            print('PASS rejected modified example:',label,flush=True)


def extreme_cases():
    sys.path.insert(0, str(ROOT))
    from greedy import solve, layout_svg
    from algorithm.verify import certificate
    for p in (20,80,180,450,900):
        m=10**p
        t=Q(1,m)
        cases=(
            ('vertices',(m,m,m+t,m,m,m+t)),
            ('vertices',(m,m,m+2,m+1,m+4,m+2+t)),
            ('sides',(1,1,2-t)),
            ('sides',(t,1,1)),
            ('sides',(t,t,t)),
        )
        for mode,values in cases:
            layout=solve(mode,values,12,12)
            rec=certificate(layout)
            check(rec['exact_priority_replayed'] and rec['all_walls_and_pairs_checked'],
                  'exact geometry audit')
            check(rec['ideal_greedy_optimal_within_proved_scope'],'twelve disks')
            check(rec['rational_witness_claimed_optimal'] is False,'witness status')
            svg=XML.fromstring(layout_svg(layout))
            check(len(svg.findall('.//{http://www.w3.org/2000/svg}circle'))==12,'svg')
        print('PASS extreme cases 5 exponent',p,flush=True)


def run(py,*args):
    proc=subprocess.run([py,'-B',*args],cwd=ROOT,timeout=90,check=True,
                        stdout=subprocess.PIPE)
    return proc.stdout


def replay(pythons):
    for j,py in enumerate(pythons):
        print(run(py,'-V').decode().strip(),flush=True)
        run(py,'-m','unittest','-q','test_greedy')
        peer=pythons[j-1]
        with TemporaryDirectory(prefix='triangle-replay-') as tmp:
            for name,_,_,n,src in CASES:
                mode,raw=next(iter(src.items()))
                out=Path(tmp)/('demo-'+name)
                run(py,'greedy.py','--'+mode,*raw,'-n',str(n),'--certify','--out',out)
                for item in ('layout.json','layout.svg','certificate.json'):
                    ref=ROOT/'algorithm'/out.name/item
                    check((out/item).read_bytes()==ref.read_bytes(),str(ref))
                run(peer,'algorithm/verify.py',out/'layout.json','--compare',
                    out/'certificate.json')
                print('PASS byte-identical files and certificate replay',name,'n',n,
                      flush=True)
        print(run(py,'review/replay_algorithm.py','--extreme-cases').decode(),
              end='',flush=True)
        print(run(py,'review/replay_algorithm.py','--reject-changes').decode(),
              end='',flush=True)
        proof=run(py,'review/example_check.py')
        check(proof==(ROOT/'review'/'example_check.log').read_bytes(),
              'independent archived layout check')
        print('PASS independent layout check matches example_check.log',flush=True)


if __name__=='__main__':
    if sys.argv[1:]==['--extreme-cases']:
        extreme_cases()
    elif sys.argv[1:]==['--reject-changes']:
        reject_changes()
    else:
        replay(sys.argv[1:] or [sys.executable])
