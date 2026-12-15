"""Substitute a new exterior bound and rational dual certificate into the L128 verifier."""
from pathlib import Path
import sys
root = Path(__file__).resolve().parent
src = (root.parent / '20261213T062805Z/search/l128.cpp').read_text()
K = int(sys.argv[1])
assert K%4 == 0
keys = [2,3,4,5,6,7,8,9,10,12,14,16,20,25] + ([30,35,40] if K>=160 else [])
rows = [list(map(int, x.split()[1:])) for x in (root/f'mesh{K}.log').read_text().splitlines() if x.startswith('record ')]
rows.sort(reverse=True)
if K==160: rows[6][-2]+=980000
assert rows[0][1]==K//4 and rows[-1][0]==1 and all(len(r)==len(keys)+15 for r in rows)
src = src.replace('../edge/dyadic.hpp','../20261213T062805Z/edge/dyadic.hpp')
src = src.replace('num=14, bins=8', f'num={len(keys)}, bins={len(rows)}')
src = src.replace('16,20,25}', ','.join(map(str, keys[11:]))+'}')
src = src.replace('128*S',f'{K}*S').replace('one128', 'scale').replace('1,128)',f'1,{K})')
src = src.replace('1/128', f'1/{K}').replace('times 128',f'times {K}').replace('[1]!=32', f'[1]!={K//4}')
for j in range(28,24,-1):
    src = src.replace(f'd[{j}]', f'd[{len(keys)+j-14}]')
src = src[:src.index('const Z arr')] + 'const Z arr[bins]['+str(len(rows[0]))+']={\n'+''.join(' {'+','.join(map(str,r))+'},\n' for r in rows)+'};\n'+src[src.index('I z(Z n)'):]
assert '128' not in src[src.index('I z(Z n)'):]
(root/f'l{K}.cpp').write_text(src)

