"""Generate T check for an upper bound of 120 degrees."""
from pathlib import Path
p=Path(__file__).resolve().parent
s=(p/'apex33.cpp').read_text()
rows=[]
for i,line in enumerate((p/'design34e.log').read_text().splitlines()):
    typ,l,u,*d=line.split()
    k,P,C,v,w,b,j,t,a,y,sl=map(int,d)
    assert sl>0
    row=[k,P+(165 if i==7 else min(300,sl//10)),C,v,w,b-25,j+(800 if i==7 else 40),t-(5000 if i==7 else 200),a,y]
    rows.append('{rat(%d,16),rat(%d,16),'%(int(float(l)*16),int(float(u)*16))+','.join('z(%d)'%x for x in row)+'},')
s=s[:s.index('{rat(128,16)')]+'\n'.join(rows)+'\n'+s[s.index('};\nRow t;'):]
s=s.replace('it<12','it<8').replace('it>=4','true').replace('it<4','false')
s=s.replace('t.v)*quarter;', 't.v)*rat(1,12);')
s=s.replace('if(kind==8)y=I(rat(23,100).a,rat(415,1000).b);','if(kind==8)y=I(rat(2679,10000).a,rat(415,1000).b);')
(p/'apex34.cpp').write_text(s)

