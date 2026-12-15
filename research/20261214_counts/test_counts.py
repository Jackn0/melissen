"""Compare the offline calculator against the original exact priority queue.
Run python3 -B test_counts.py in this folder. Requires Node and the previous run.
"""
import json, subprocess, random
from pathlib import Path
from check_heap import counts

if not __debug__:
    raise SystemExit('Please remove -O')
here=Path(__file__).resolve().parent
source=(here/'index.html').read_text(encoding='utf-8').split('<script id="math">')[1].split('</script>')[0]
samples=[
    ['1','1','1'], ['3','4','5'], ['32','33','33'], ['1','10','10'], ['1','100','100'],
    ['6','5','5'],['5.999999999999999999999999999999999999999999','5','5'],
    ['6.000000000000000000000000000000000000000001','5','5'],
    ['3/5','1/2','1/2'],['1','1','0.99999999999999999999999999999'],
    ['1','1','1.00000000000000000000000000001'],['2','3','4'],['10','12','11']]
gen=random.Random(8019)
for _ in range(75):
    x,y,z=(gen.randint(1,50) for _ in range(3))
    samples.append(list(map(str,(x+y,y+z,z+x))))
js=source+'\nconst samples='+json.dumps(samples)+""";
console.log(JSON.stringify(samples.map(v=>{
const r=solve(v);
return [Number(r.nine),Number(r.full)];
})));
"""
out=json.loads(subprocess.check_output(['node','-e',js]))
assert len(out)==len(samples)
for i,(s,res) in enumerate(zip(samples,out)):
    expected=counts(s)
    assert expected==tuple(res),(s,res,expected)
    if i<13:print('PASS',s,'R/9 and R/160 counts',res)
assert out[5][0]==out[6][0] and out[7][0]==out[5][0]-2
print('PASS',len(out),'instances, including exact ties at R/9 and adjacent rational inputs')

