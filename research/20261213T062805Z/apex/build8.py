"""Reproduce the small changes to the 1/6 verifier. Only eight.cpp matters for proof."""
from pathlib import Path
from fractions import Fraction
import re
p=Path(__file__).parent
s=(p/'six.cpp').read_text()
tab=[]
for i,m in enumerate(re.findall(r'\[(.*?)\]', (p/'dense8.log').read_text().replace('\n',' '))):
    k,p0,c,u,v,b,j,T,W,Y,sl=map(lambda a:round(Fraction(a)*10**6),m.split())
    row=[k,p0+(2200 if i>=6 else 450),c,u,v,b-210,j+370,T-3000,950000,165000]
    tab.append("{rat(%d,4),rat(%d,4),"%(24+i,25+i)+",".join("z(%d)"%a for a in row)+"},")
assert len(tab)==8
s=s[:s.index('{5,rat')]+ '\n'.join(tab)+'\n'+s[s.index('};\nRow t;'):]
s=s.replace('if(wall)e=e-h*t.P-positive(sq(b*c/(b+c+h*2))-unit);',
    '''if(wall)e=e-h*t.P-positive(sq(b*c/(b+c+h*2))-unit);
 else e=e-positive(sq(unit/(unit/a+unit/b+unit/c+unit*2/h))-unit);''')
s=s.replace(' return regular(a,b,r,kind==7);',
    ''' if(kind==8){
    // The obtuse anchor. Pay for all its angular correction and cost together.
    F lamdiff=(root(r)-root(b))*t.u+(sq(r)-sq(b))*t.v;
    I extra=((root(t.U)-1)*t.u+(sq(t.U)-1)*t.v)*quarter;
    return regular(a,b,r,false)-F(t.T)+F(extra)-(F(quarter)-angle(a)*(2*ip))*lamdiff;
 }
 return regular(a,b,r,kind==7);''')
s=s.replace('if(kind==4||kind==6)return','if(kind==4||kind==6||kind==8)return')
s=s.replace('(cost-3*t.T-extra).a<0','(cost-2*t.T-extra).a<0||(cost-3*t.T).a<0')
s=s.replace('it<4','it<8').replace('kind<8','kind<9')
s=s.replace('rat(58,100)','rat(48,100)').replace('      Box x{kind==0?', '      if(kind==8)y=I(rat(23,100).a,rat(415,1000).b);\n      Box x{kind==0?')
(p/'eight.cpp').write_text(s)
