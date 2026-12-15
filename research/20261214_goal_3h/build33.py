"""Insert the exact dual coefficients and separate T vs W cases of the R33 verifier."""
from pathlib import Path
p=Path(__file__).resolve().parent
s=(p.parent/'20261213T062805Z/apex/eight.cpp').read_text().replace('../edge/dyadic.hpp','../20261213T062805Z/edge/dyadic.hpp')
rows=[]
for i,line in enumerate((p/'design33.log').read_text().splitlines()):
    typ,l,u,*d=line.split()
    k,P,C,v,w,b,j,t,a,y,sl=map(int,d)
    assert sl>0
    if typ=='W':
        P+=min(500,sl//11)
    if typ=='T':P+=min(300,sl//10)
    row=[k,P,C,v,w,b-40,j+45,t,a,y]
    rows.append('{rat(%d,16),rat(%d,16),'%(int(float(l)*16),int(float(u)*16))+','.join('z(%d)'%x for x in row)+'},')
s=s[:s.index('{rat(24,4)')]+'\n'.join(rows)+'\n'+s[s.index('};\nRow t;'):]
s=s.replace('if(lv>98','if(lv>104').replace('rat(92,100)','rat(96,100)').replace('rat(9,100)','rat(44,1000)').replace('it<8','it<12').replace('if((cost-2*t.T-extra).a<0||(cost-3*t.T).a<0||(cost-t.W-2*t.Y).a<0||(t.b-t.j).a<0)', 'if((it>=4&&((cost-2*t.T-extra).a<0||(cost-3*t.T).a<0))||(it<4&&(cost-t.W-2*t.Y).a<0)||(t.b-t.j).a<0)')
s=s.replace('if(argc>=3&&kind!=atoi(argv[2]))continue;', '''if(it<4 && (kind==4||kind==6||kind==8))continue;
      if(it>=4 && (kind==2||kind==3||kind==5||kind==7))continue;
      if(argc>=3&&kind!=atoi(argv[2]))continue;''')
(p/'apex33.cpp').write_text(s)

