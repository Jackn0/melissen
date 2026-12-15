"""Patched mixed-threshold verifier with 4 positive high-threshold coefficients."""
from pathlib import Path
here=Path(__file__).resolve().parent
src=(here.parent/'20261214_structure/cert/mix.cpp').read_text()
rows=[line.split()[1:8] for line in (here/'fit32c.log').read_text().splitlines()]
src=src.replace('#include "dyadic.hpp"','#include "../20261214_structure/cert/dyadic.hpp"')
src=src.replace('k,g4,g9,lambda,c','k,g4,g9,g12,g16,lambda,c')
src=src[:src.index(' {24,')]+''.join(' {'+','.join(row)+'},\n' for row in rows)+src[src.index('};\nI R'):]
src=src.replace('T4,T9,g4,g9,','T4,T9,T12,T16,g4,g9,g12,g16,')
src=src.replace('p=p-pos(v-F(T4))*g4;', 'p=p-pos(v-F(T4))*g4-pos(v-F(T12))*g12-pos(v-F(T16))*g16;')
src=src.replace('pos(F(T9)-sq(r))*g9;', 'pos(F(T9)-sq(r))*g9+pos(F(T12)-sq(r))*g12+pos(F(T16)-sq(r))*g16;')
src=src.replace('d>128','d>160').replace('d>16)knots','d>128)knots').replace('knots.insert(128)','knots.insert(160)')
src=src.replace('T9=sq(rat(k,9));','T9=sq(rat(k,9));T12=sq(rat(k,12));T16=sq(rat(k,16));')
src=src.replace('g4=rat(p.g4,100000);g9=rat(p.g9,100000);','g4=rat(p.g4,100000000);g9=rat(p.g9,100000000);g12=rat(p.g12,100000000);g16=rat(p.g16,100000000);')
src=src.replace('g9.a<0||','g9.a<0||g12.a<0||g16.a<0||')
src=src.replace('lambda=rat(p.lambda,1000);bwall=rat(p.c,100000);','lambda=rat(p.lambda,100000000);bwall=rat(p.c,100000000);')
src=src.replace('1-g4-g9','1-g4-g9-g12-g16').replace('1-T4*g4-T9*g9','1-T4*g4-T9*g9-T12*g12-T16*g16')
(here/'mix32.cpp').write_text(src)

